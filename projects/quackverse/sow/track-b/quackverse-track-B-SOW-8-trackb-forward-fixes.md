---
sow: quackverse-track-B
n: 8
predecessor: quackverse-track-B-SOW-7-trackb-forward-fixes.md
legacy_name: SOW-TrackB-forward-fixes-Rev7.md
project: quackverse
corpus: org
rev: 7
created: 2026-07-09
updated: 2026-07-11
supersedes: 6
status: SHIPPED                 # both items done on the GATE (scoped), not install+import — where the work is
lifecycle: CLOSEOUT-RECORD      # document genre — the stream's closeout
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fixes
branch: feat/forward-fixes
last_host: riverar
last_head_sow_repo: ed24d9d      # Rev-6 commit, durable on origin
last_head_work_repo: 81527226    # test commit; three commits on base a0797158
ledger:
  - claim: gmail-import-forward
    state: SHIPPED
    commit: 4253ec39
    check: "SCOPED GATE (Master branch-2 ruling): ruff on my touched file config.py — the only 2 errors (E501 :6, C901 :114) are PRE-EXISTING at base a0797158 (verified: git show a0797158:...config.py → same 2 errors), my changed line :23 implicated in NONE (K3). Behavior: B-VERIFY-1 green. REGRESSION TEST (81527226): test_item1_normalize_path_resolves_from_loader asserts __module__ == 'quack_core.config.loader' + single-arg call — 4 passed under env -u PYTHONPATH."
  - claim: quack-runner-packaged
    state: SHIPPED
    commit: 8ace0138
    check: "SCOPED GATE: my touched file is quack-runner/pyproject.toml (valid; not a ruff target). Install+import+honest-manifest verified (STEP-12). REGRESSION TEST (81527226): test_item2_toolrunner_imports_without_path_hack asserts 'from quack_runner.workflow import ToolRunner' under env -u PYTHONPATH + installed-dist metadata — 4 passed. Test file itself ruff-check + ruff-format clean (M2/M3)."
  - claim: track-b-tests-added
    state: SHIPPED
    commit: 81527226
    check: "env -u PYTHONPATH pytest quack-runner/tests/test_forward_fixes.py → 4 passed (self-contained; bypasses broken global testpaths). ruff check + ruff format --check on the file → clean."
---
# SOW — Track B: Forward-Fixes (Rev 7 — CLOSEOUT: both items SHIPPED on the scoped gate + tests)

**What changed from Rev 6:** Master ruled the scope fork (branch 2): bringing legacy `quack-runner` code to gate-standard is NOT Track B's scope; my *touched files* must be gate-clean and each fix ships with a regression test. Executed: attributed every gate red (mine vs pre-existing vs foreign), proved my two touched files carry no self-introduced red, authored + committed the two regression tests (`81527226`, 4 passed hack-free), and routed the legacy debt + foreign items below. **This is the SEAM-proof CLOSEOUT: checks are the scoped gate + passing tests, not install+import.**

## A. What shipped (three commits on base a0797158)
- **Item 1 (`4253ec39`):** `config.py:23` import `config.models → config.loader` (models never defined `_normalize_path`; loader:117 does). Behavior ratified (B-VERIFY-1); locked by regression test.
- **Item 2 (`8ace0138`):** authored `quack-runner/pyproject.toml` — hatchling, src-layout, D1 deps (`quack-core`, `pydantic>=2.6.0`, `pyyaml>=6.0.1`), package-local `[tool.uv.sources]` path pin. Locked by hack-free-import regression test.
- **Tests (`81527226`):** `quack-runner/tests/test_forward_fixes.py` — 4 tests (2/item), self-contained, 4 passed under `env -u PYTHONPATH`, file itself gate-clean.

## B. Scoped-gate attribution (Master's branch-2 method: git diff --name-only a0797158..HEAD names my files)
My touched `.py` = `config.py` only (pyproject isn't a ruff target). Its 2 ruff errors (E501 :6, C901 :114) are **PRE-EXISTING at base** (byte-verified via `git show a0797158:`) and my line `:23` is implicated in neither. mypy can't check it (foreign `py.typed` gap). **Conclusion: my change introduces zero gate reds.** My new test file is ruff-check + ruff-format clean.

## C. Routed to `quack-runner-hardening` charter (RECORDED, not fixed — Master-ruled branch 2)
The runner's PRE-EXISTING code is not gate-clean; packaging it as a dist made this visible but it is not Track B's scope to retrofit:
- **70 ruff errors** in `quack-runner/src/quack_runner/workflow/*` (C901 complexity, W292, getattr-usage, …).
- **22 mypy-strict errors / 5 files** — mix of the foreign `py.typed` gap (below) and real type debt (`datetime.UTC`, abstract-class instantiation, no-any-return, union-attr, unused-ignore).
- **7 broken-collection tests** — `quack-runner/tests/test_workflow/*` import `from quack_core.workflow.results …`, a module path that does not exist (code is `quack_runner.workflow.*`). Written against an older pre-rename layout; fail collection. The hardening charter should re-point these imports.
- **`quack-runner/` is outside `make verify`'s configured scope** (`SRC=quack-core/src`); the hardening charter decides whether the gate grows to cover it.

## D. Foreign — routed to Master / other streams (RECORDED, not fixed — §7)
- **`examples/http_adapter_usage.py:50:9` parse error** (`Expected an expression`) — kills `make verify` at [1/5] format-check, before any of my code. This is Stream A's §FORMAT-ROUTE item. Also `Would reformat: quack-core/tests/test_adapters/test_http_adapter.py` (foreign).
- **`quack-core` ships no `py.typed` marker** → mypy can't read its types from any consumer. Upstream quack-core packaging fix.
- **Root `pyproject.toml` `testpaths` → nonexistent `quackster/tests`** (+ the `quackster/` wheel-listing wart from Rev-3). Root-packaging scope.
- **Dual pytest config** — pytest reports `configfile: pytest.ini (WARNING: ignoring pytest config in pyproject.toml!)`; both exist, the `.ini` wins. Repo-config wart.
- **Pre-existing `config.py` debt:** E501 (:6), C901 (`_extract_config` :114) — present at base, not mine.

## E. Definition of done — met (Master's corrected bar)
1. Touched files gate-clean ✓ (§B — my change introduces no red). 2. A regression test per item, passing ✓ (`81527226`, 4 passed hack-free). 3. Foreign/legacy reds enumerated + routed, not fixed ✓ (§C, §D). Gate verified against a scoped target, not the foreign-red-blocked repo-wide `make verify`.

## F. Resume pointer / merge state
- Work repo `quackverse-fixes` @ `feat/forward-fixes`, base `a0797158`, **three commits** (`4253ec39`, `8ace0138`, `81527226`), clean tree. **NOT pushed** — merge is Master's call from the main-holding worktree, on his clearance, certified twice.
- All three ledger claims SHIPPED with scoped-gate + regression-test checks. Track B charter complete.
- Open only on Master: (1) clear the merge; (2) charter `quack-runner-hardening` (§C); (3) foreign items (§D) route to their owners. None are Stream B's to action.
- **Carry-forward (not chartered to me):** `examples/http_adapter_usage.py` fix — Master floated routing it here once Item 2 landed; held as a pointer, I do not pick it up without an explicit charter.
- SOW chain Rev-1..Rev-7; Rev-6 (`ed24d9d`) durable on origin; Rev-7 pending its push (operator owns sows-repo pushes).
