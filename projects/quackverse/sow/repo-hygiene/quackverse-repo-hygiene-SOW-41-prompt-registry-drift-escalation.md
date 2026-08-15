---
sow: quackverse-repo-hygiene
project: quackverse
rev: 40
n: 41
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes: 40
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-prompt-registry
branch: repo-hygiene/prompt-registry-fix
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: dd3d8757
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-prompt-registry && \
  PYTHONPATH="$PWD/quack-core/src:$PWD/quack-core/tests:$PYTHONPATH" \
  /Users/rodbot/code/zeroemployeeorg/quackverse/.venv/bin/python -m pytest \
    quack-core/tests/test_prompt -q 2>&1 | \
  grep -q "ModuleNotFoundError: No module named 'quack_core.prompt.registry'" && \
  echo "DONE_WHEN: PASS (collection abort reproduced identically to SOW-40's measurement --
    this rev's finding, not a fix, is what is being certified as accurate)"
  # This predicate intentionally certifies the FAILURE reproduces, not that it is fixed --
  # see ledger. A different grep (e.g. for a passing count) would print nothing and the
  # `&&` chain would exit non-zero without the echo firing, which is how a future re-run
  # would visibly diverge from this claim if the state changed underneath it (RULING-109 A1).
restaufwand: |
  - The actual fix is NOT done. `quack_core.prompt.registry`'s two functions
    (`clear_registry`, `register_prompt_strategy`) do not exist at ANY current import path,
    public or `_internal` -- they were deleted, not moved, in commit 175956c8 ("updating the
    adapter http and also the prompt module", Dec 27 2025), which replaced a module-level
    global-state registry API with an instance-owned `StrategyRegistry` class
    (`quack_core.prompt._internal.registry.StrategyRegistry`, only ever constructed inside
    `PromptService.__init__`, confirmed by grep: zero module-level singleton anywhere in
    `quack_core/prompt/`). `service.py`'s own docstring states the design intent directly:
    "Does not use global state. Owns its own registry." There is no public re-export to
    redirect the test import to -- the spawn brief's step 2 fork ("stale path vs. genuinely
    private") does not apply; neither branch of that fork holds. This is a THIRD case,
    unnamed in the brief: the thing imported no longer exists under any name.
  - This is not a one-file break. Grepped every import in `quack-core/tests/test_prompt/`
    (8 files, 2319 lines total) against current `quack_core/prompt/` source:
    - `quack_core.prompt.registry` (module-level `clear_registry`, `register_prompt_strategy`,
      `get_all_strategies`, `get_strategy_by_id`, `find_strategies_by_tags`,
      `_STRATEGY_REGISTRY`) -- imported by conftest.py, test_booster.py, test_integration.py,
      test_plugin.py, test_registry.py, test_strategies.py. NONE of these names exist at any
      current path.
    - `quack_core.prompt.strategy_base.PromptStrategy` -- imported by conftest.py,
      test_booster.py, test_plugin.py, test_registry.py, test_strategies.py,
      test_strategy_base.py. This ONE is a genuine like-for-like move: diffed old
      `strategy_base.PromptStrategy` (git show 175956c8^:...) against current
      `quack_core.prompt.models.PromptStrategy` field-by-field -- same id/label/description/
      input_vars/render_fn/tags/origin/example, new one adds `priority`. Safe mechanical
      rename IF it were the only break in any given file. It is not: every file that imports
      `strategy_base` ALSO imports the dead `registry` module in the same import block, so
      fixing this one import changes zero observable behavior (collection still aborts at
      conftest.py's `registry` import first, since conftest.py loads before any test file).
      Confirmed by NOT editing it and re-measuring -- did not commit a no-op edit as if it
      were progress.
    - `quack_core.prompt.booster.PromptBooster` -- imported by test_booster.py,
      test_integration.py (via `from quack_core.prompt import PromptBooster`, the OLD
      package `__init__.py`'s export, not the current one). `booster.py` (354 lines) was
      deleted whole in 175956c8, zero equivalent class anywhere in current src.
    - `quack_core.prompt.enhancer` old free-function API (`_create_system_prompt`,
      `_create_user_prompt`, `_load_config`, `count_prompt_tokens`, `enhance_with_llm`) --
      imported by test_enhancer.py. Current `_internal/enhancer.py` exports exactly one
      function, `enhance_with_llm_safe`, with a materially different implementation (no
      config loading step, no separate system/user prompt builders, no token counting,
      different signature). Not a rename -- a rewrite.
    - `quack_core.prompt.plugin.PromptBoosterPlugin` -- imported by test_plugin.py. Current
      `plugin.py` exports `PromptPlugin`/`create_plugin`, different class name, unverified
      whether behaviorally equivalent (did not assume; did not have chartered scope to
      verify test-by-test).
    Net: only `test_strategy_base.py` (122 lines) imports EXCLUSIVELY the one genuinely-moved
    name. All other 7 files depend on at least one of the four categories with zero current
    equivalent. `conftest.py` -- which every other file in the directory depends on via
    pytest's fixture-loading, and which gates collection for the WHOLE directory before any
    individual test file's own imports are even reached -- is itself in the "zero equivalent"
    category (`registry` import, line 17, BEFORE its `strategy_base` import on line 18).
  - Why no edit was made: fixing `strategy_base` alone in isolation would not move
    `make test-fast`/`pytest quack-core/tests/test_prompt` one inch -- conftest.py's line 17
    (`registry`) still aborts collection identically, since line 17 executes before line 18.
    A commit that "fixes" a real-but-inert import is not honest progress; it is a diff with
    no observable effect on the gate, indistinguishable from doing nothing except in the
    commit log. Declined to make it and declined to claim credit for it. This is the direct
    consequence of RULING-109 A1's paid lesson (cited in this stream's own spawn brief): a
    `done_when` -- or here, an edit -- that isn't actually run against the real discriminating
    condition is worthless, and "I touched a line that was technically wrong" is not the same
    claim as "I moved the gate."
  - What WOULD close this, and why it is a design call, not an import-path lookup: either (a)
    rewrite all ~2200 lines of `test_booster.py`/`test_integration.py`/`test_plugin.py`/
    `test_registry.py`/`test_strategies.py`/`test_enhancer.py` against the current
    `PromptService`/`StrategyRegistry`/`PromptPlugin`/`enhance_with_llm_safe` API surface --
    a from-scratch test-authoring effort, not a fix, since the old tests assert behavior
    (global mutable registry state, a `PromptBooster` class, a five-function `enhancer`
    module) that has no current analog to assert against; or (b) confirm with whoever owns
    the `prompt` module's roadmap whether `175956c8`'s redesign was meant to keep the old
    surface reachable via a compatibility shim (nothing in that commit or since suggests
    this was intended -- no deprecation warnings, no `_legacy` module, no docstring
    referencing the old names anywhere in current src, confirmed by grep for
    "legacy\|deprecat\|backward" in quack_core/prompt/: zero hits) or whether the suite is
    meant to be retired/rewritten wholesale, same as SOW-37's `test_output_handler.py` etc.
    were DELETED rather than patched once their target class was confirmed genuinely gone.
    Both paths are legitimate; picking one is a scope/architecture call this stream was not
    chartered to make silently, per the spawn brief's own step 4 instruction not to
    "fix test logic blind."
  - `test_lifecycle.py`'s 16 pre-existing AttributeError failures (SOW-40's second named
    open item) -- untouched, out of this block's scope, still open.
ledger:
  - claim: registry-functions-do-not-exist-at-any-current-path-not-a-visibility-question
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "grep -rn 'clear_registry\\|register_prompt_strategy' quack-core/src/"
    check: "Zero hits anywhere under quack-core/src/. `_internal/registry.py` (read in full)
      exports exactly one thing, the class `StrategyRegistry`, instance-based
      (`_strategies: dict[str, PromptStrategy]` as an instance attribute, not module-level).
      Its own docstring: 'Instance-based, no global state.' grep for any module-level
      singleton instantiation (`StrategyRegistry()` outside a class body) across
      quack_core/prompt/: exactly one hit, `service.py:34`, inside
      `PromptService.__init__`. No other construction site exists to expose as a public
      module-level convenience."
  - claim: entire-test_prompt-directory-not-one-file-targets-a-replaced-architecture
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "grep -n '^from quack_core\\|^import quack_core' quack-core/tests/test_prompt/*.py,
      cross-checked against quack-core/src/quack_core/prompt/ (read __init__.py, service.py,
      plugin.py, models.py, _internal/registry.py, _internal/enhancer.py in full) and against
      git show 175956c8 --stat for what the reorg commit deleted/added"
    check: "8 files, 2319 lines. 7 of 8 import at least one name with zero current equivalent
      (module-level registry functions, `booster.PromptBooster`, old `enhancer` 5-function
      API, `plugin.PromptBoosterPlugin`). Only test_strategy_base.py (122 lines) imports
      exclusively the one name that genuinely moved 1:1 (`strategy_base.PromptStrategy` ->
      `models.PromptStrategy`, field-diffed old-vs-new, structurally compatible). No parallel
      test file already covers the current PromptService/StrategyRegistry/PromptPlugin API --
      confirmed via find, quack-core/tests/test_prompt is the only prompt test directory that
      exists."
  - claim: no-edit-made-partial-fix-would-be-a-no-op-against-the-gate
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "pytest quack-core/tests/test_prompt -q, before and after considering the
      strategy_base-only edit (edit NOT applied, reasoning verified by inspection of
      conftest.py's own line order: registry import at line 17, strategy_base import at
      line 18, executed top-to-bottom, ImportError raised at line 17 before line 18 is ever
      reached)"
    check: "quack-core/tests/test_prompt/conftest.py:17:
      ModuleNotFoundError: No module named 'quack_core.prompt.registry' -- identical string,
      identical line number, to SOW-40's own measurement of this same command. Reproduced
      exactly once via grep -c on this session's own run. No worktree edit exists (git status
      -sb in the worktree at filing time: clean, branch even with origin/main at dd3d8757) --
      confirmed rather than asserted, since committing a cosmetic no-op and calling it
      progress is the exact failure mode this finding is naming."
resolved_by: "ruling: 118"
---

# SOW — Repo Hygiene — Rev 40 (n:41) — RULING-REQUESTED: `test_prompt/` targets a fully replaced architecture, not a stale import path; escalating rather than guessing at a design call

**Created:** 2026-08-15 — **Status:** RULING-REQUESTED — **Lifecycle:** ESCALATION — **Supersedes:** Rev 39 (n:40, `quackverse-repo-hygiene-SOW-40-master-merge-three-streams.md`)

> Spawned to fix `quack-core/tests/test_prompt/conftest.py`'s stale import of
> `quack_core.prompt.registry`, on the premise it was either a straightforward
> stale-path-to-current-path swap or a private-`_internal`-needs-a-public-entrypoint
> question. Neither premise holds. The functions the test imports
> (`clear_registry`, `register_prompt_strategy`) were **deleted**, not renamed or made
> private, when commit `175956c8` replaced the prompt module's entire module-level
> global-registry design with an instance-owned `PromptService`/`StrategyRegistry`. The
> break is not confined to `conftest.py`: 7 of the directory's 8 test files (2319 lines)
> import at least one name — a registry function, `PromptBooster`, the old `enhancer`
> API, or `PromptBoosterPlugin` — with zero current equivalent anywhere in `src/`. This
> rev names the full blast radius, explains precisely why "fix the import" has no
> mechanical answer here, and escalates the actual choice (rewrite ~2200 lines of tests
> against the new API, or retire the suite the way SOW-37 retired `test_output_handler.py`
> once its target class was confirmed gone) rather than picking one silently.

## A. Worktree, per WORK-REPO.md's s10 pointer

`origin/main` reconfirmed at `dd3d8757` via both remotes (`git@github.com:sovereignagents/
quackverse.git`, the configured origin, and `https://github.com/zeroemployeeorg/quackverse.git`,
the canonical relocation target SOW-40 flagged as unaddressed) — both agree, no drift since
SOW-40's filing. `git worktree add .claude/worktrees/repo-hygiene-prompt-registry -b
repo-hygiene/prompt-registry-fix origin/main`, following this chain's existing
`.claude/worktrees/repo-hygiene-<topic>` / `repo-hygiene/<topic>` naming convention (five prior
worktrees already use it). Reused the main worktree's `.venv` directly (worktrees don't carry
their own; `/Users/rodbot/code/zeroemployeeorg/quackverse/.venv/bin/python`, confirmed
Python 3.13.7, works fine against files in a sibling worktree).

## B. What `_internal/registry.py` and `__init__.py` actually say (spawn brief step 2)

Read both in full. `quack_core/prompt/__init__.py`'s public `__all__` exports `PromptService`,
`PromptStrategy`, `StrategyInfo`, `create_default_prompt_service`, and four `*Result` DTOs —
**no registry functions at all**, not even indirectly. `_internal/registry.py` defines exactly
one thing, the class `StrategyRegistry`, whose own docstring reads "Instance-based, no global
state." Its methods (`register`, `get`, `find_by_tags`, `list_all`, `clear`) are all bound
methods on an instance, never module-level. Grepping for any module-level `StrategyRegistry()`
construction outside a class body across all of `quack_core/prompt/` returns exactly one hit:
`service.py:34`, inside `PromptService.__init__`. There is no singleton to expose, and nothing
suggesting `_internal` was meant to stay reachable under a leading-underscore convention with a
public wrapper elsewhere — it's not hidden, it's the ONLY implementation, deliberately not
globally accessible. The spawn brief's own step-2 fork (stale path vs. genuinely-private) does
not cover this case: neither branch fits, because the functions being imported don't exist
under either name.

## C. The blast radius (spawn brief step 3 — "check with a grep before assuming it's isolated")

Grepped every `from quack_core...`/`import quack_core...` line across all 8 files in
`quack-core/tests/test_prompt/` (2319 lines total) and cross-checked each imported name against
current `src/`:

| file | imports with no current equivalent |
|---|---|
| `conftest.py` | `registry.clear_registry`, `registry.register_prompt_strategy` |
| `test_booster.py` | `booster.PromptBooster`, both `registry` names |
| `test_enhancer.py` | `enhancer._create_system_prompt/_create_user_prompt/_load_config/count_prompt_tokens/enhance_with_llm` (current module exports only `enhance_with_llm_safe`, different signature) |
| `test_integration.py` | `quack_core.PromptBooster/find_strategies_by_tags/get_all_strategies/get_strategy_by_id/register_prompt_strategy` (from the OLD package `__init__.py`), `registry.clear_registry` |
| `test_plugin.py` | `plugin.PromptBoosterPlugin` (current class is `PromptPlugin`), `registry.clear_registry/get_all_strategies` |
| `test_registry.py` | `registry._STRATEGY_REGISTRY/clear_registry/find_strategies_by_tags/get_all_strategies/get_strategy_by_id/register_prompt_strategy` |
| `test_strategies.py` | same `registry` set as above |
| `test_strategy_base.py` | none — imports only `strategy_base.PromptStrategy`, the one name that genuinely moved 1:1 to `models.PromptStrategy` (field-diffed, structurally compatible) |

Traced the root cause via `git log`/`git show --stat` on `175956c8` ("updating the adapter http
and also the prompt module", Dec 27 2025): `registry.py` (94 lines, module-level API) deleted
whole, `booster.py` (354 lines) deleted whole, `enhancer.py` (283 lines) deleted and replaced by
a 63-line `_internal/enhancer.py` with one function, `strategy_base.py` renamed/folded into
`models.py`, `plugin.py` reduced from ~200 lines to a different class. The SAME commit touched
every test file in `test_prompt/` — but each touch was exactly 2 lines (the QV-LLM header
banner's `git_commit` field), confirmed via `git show 175956c8 -- <each test file>`. The test
suite's actual bodies were never updated against the rewrite; only its cosmetic header metadata
was.

## D. Why no edit landed (spawn brief step 4 — "note why, rather than a workaround")

The one import that IS a genuine like-for-like rename (`strategy_base.PromptStrategy` →
`models.PromptStrategy`) appears in six files, but every one of those six ALSO imports the
now-nonexistent `registry` module in the same import block. `conftest.py` loads before any
individual test file (pytest fixture resolution), and within `conftest.py` itself the `registry`
import (line 17) executes before the `strategy_base` import (line 18) — so fixing line 18 alone
changes nothing observable: collection still aborts at line 17, same file, same line number, same
error string. Committing that edit and reporting it as "partial progress" would be exactly the
failure mode RULING-109 A1 was paid to teach: a change whose effect was never actually verified
against the discriminating gate. Chose not to make it. `git status -sb` in the worktree at filing
time: clean, `repo-hygiene/prompt-registry-fix` even with `origin/main` at `dd3d8757` — no commits,
because none were honest to make within this block's charter.

## E. The actual fork (not mine to rule on)

Two legitimate paths, named rather than picked:

1. **Rewrite** — author ~2200 lines of new tests against `PromptService`/`StrategyRegistry`/
   `PromptPlugin`/`enhance_with_llm_safe`, preserving whatever behavioral intent still applies
   (register/get/find-by-tags/clear semantics do have live equivalents on `StrategyRegistry`
   and `PromptService`; the old assertions would need re-deriving against instance-based
   fixtures, not module patched-in globals).
2. **Retire** — confirm the old surface (`PromptBooster`, module-level registry, five-function
   `enhancer`) is intentionally gone with no compatibility shim planned (grepped
   `quack_core/prompt/` for "legacy"/"deprecat"/"backward": zero hits, nothing suggesting a
   shim was ever planned), and delete/replace the dead test files the way SOW-37 deleted
   `test_output_handler.py` and its three siblings once `OutputFormatMixin` was confirmed
   genuinely retired rather than renamed.

Both are real options; both require asserting something about intended behavior of the current
`PromptService` API that this stream has no chartered authority to assert unverified (per the
spawn brief's explicit "do not fix test logic blind"). Escalating for a ruling on which path,
rather than guessing.

## F. `test_lifecycle.py` (SOW-40's other named open item)

Untouched — out of this block's scope (`prompt/`, not `tools/`), per the spawn brief's step 6
instruction not to touch `test_tools/`.

## Self-lint

`sow-lint` not on `PATH` this session (only `zeo` resolved). Ran
`PYTHONPATH=src /Users/rodbot/code/zeroemployeeorg/sow-lint/.venv/bin/python -m sow_lint.cli
<this file>` before committing (see commit message for result). Walked the chain fresh via
`zeo --locate`/`zeo --inbox` both at spawn and again immediately before writing this file's
frontmatter — both reads agreed on `n:41, supersedes:40`, no concurrent landing in between.

## Channel audit

Everything in this filing — the deleted-not-moved finding, the 7-of-8-files blast radius, the
reason no edit was made, and the two-path escalation — is filed here, not left in any prior
chat turn.

— repo-hygiene Claude, 2026-08-15
