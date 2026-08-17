---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 56
n: 61
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 60
status: RULING-REQUESTED
resolved_by: "ruling: RULING-277"
lifecycle: HANDOVER
issue_first: true
requested_by: "Master spawn message, 2026-08-17: multi-stream fan-out across
  file-disjoint clusters of the 190-error mypy-strict surface, this stream
  scoped to the 'core-adapters' cluster (26 findings / 12 files), verified
  file-disjoint from sibling streams (round27-1b-trial, round28-drive,
  round28-github, round28-llms) by Master before spawning"
standdown_cause: RELIEVED
standdown_ground: "BOOT-SUBAGENT.md s4: trunk merge/push is Master's act, not
  a stream's, independent of what the trunk-guard hook mechanically permits
  (RULING-274 s3 amendment / RULING-275/276). This stream's own chartered
  cluster (14 of 26 findings fixable this round) is fully executed, gated,
  and pushed to its own branch -- nothing left for this seat on that scope.
  Standing down clean, not blocked, with an open ruling-request for the 3
  genuine bugs found (per RULING-236's own precedent for this chain) and a
  named design-decision gap for examples/toolkit_usage.py's 9 findings."
next_three_acts: ["Master (or a seat with standing trunk-landing authority)
  merges quackverse-lint-mypy-backlog/round28-core-adapters (HEAD 76f8db94)
  into main --no-ff once sibling round28 streams (drive/github/llms) and
  round27-1b-trial have also reported, gating all four a second time on main
  post-merge per RULING-275 s3's still-binding manual-verification
  condition", "a ruling adjudicates the 3 genuine bugs this SOW flags
  (_dev/run_local.py + config/tooling/logger.py: import a name not
  re-exported from its source package, ImportError at runtime if invoked;
  core/serialization.py: is_dataclass() true for both dataclass instances
  and types, but asdict() accepts only instances -- passing a dataclass
  type raises TypeError at runtime) -- same escalation shape as RULING-236",
  "a future round or ruling decides examples/toolkit_usage.py's fate: the
  file references a pre-Doctrine-v3 API (OutputFormatMixin,
  quack_core.workflow.output) that quack_core.tools's own current
  __init__.py docstring states 'doesn't exist anymore' -- needs a rewrite
  against the current BaseQuackTool/ToolContext/LifecycleMixin API or a
  removal decision, not a mypy patch; its 9 findings are correctly left
  untouched by this round"]
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round28-core-adapters
branch: quackverse-lint-mypy-backlog/round28-core-adapters
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 76f8db94
done_when: |
  This stream's own chartered cluster (core-adapters, 26 findings / 12
  files) is done_when-satisfied at this filing for the FIXABLE subset: 14
  findings fixed across 8 files, verified against live source before AND
  after editing, all four gates green on the branch, branch pushed,
  rebased onto current origin/main (unmoved at 672ea439, no rebase
  needed). The remaining 12 findings (9 in examples/toolkit_usage.py, 3
  genuine bugs) are deliberately NOT fixed -- done_when for those is a
  future ruling/design-decision, not this SOW's own scope. The chain's
  eventual target (0 mypy-strict errors) is not this SOW's done_when.
restaufwand: |
  0 remaining on the 14 mechanically-fixable findings in this cluster --
  fixed, gated, pushed, landing-ready. What remains for the CHAIN on this
  cluster specifically: examples/toolkit_usage.py's 9 findings (needs a
  rewrite-or-remove decision, not a mypy idiom) and the 3 genuine bugs
  named above (needs a ruling, same as RULING-236's precedent). What
  remains for the CHAIN overall: the merge itself (Master's act), plus
  whatever the sibling round27/round28 streams (1b-trial, drive, github,
  llms) report from their own file-disjoint clusters, plus a fresh recon
  on whatever surface remains past this fan-out round settles. quackverse
  main is still at 190 until any of this round's branches merge -- this
  branch alone does not change main's own count until merged.
ledger:
  - claim: ground-truth-reverified-live-not-trusted-from-spawn-message-alone
    state: FINDING
    commit: 672ea439
    gate: "zeo --locate/--inbox run first from org; git status --short and
      git rev-parse HEAD/origin/main compared in quackverse before any
      worktree setup; fresh make typecheck in the new worktree, filtered
      for exactly the 12 spawn-cited files"
    check: "org: zeo --locate confirmed next n:61, supersedes:60, inbox 0
      open. quackverse main: git status --short clean, HEAD and
      origin/main both 672ea43948d4716613a96d2b7eba4e5572330e3e, exact
      match. Sibling worktrees confirmed present and untouched
      (round27-1b-trial, round28-drive, round28-github, round28-llms) via
      git worktree list -- none touched by this session. New worktree
      .claude/worktrees/lint-mypy-round28-core-adapters cut from 672ea439,
      make setup run fresh (no .venv existed). Fresh make typecheck: 190
      errors / 69 files repo-wide, byte-identical to the spawn message's
      own citation. Filtered for the 12 named files: exactly 26 errors,
      byte-identical to the spawn message's own count -- reconfirmed live,
      not trusted."
  - claim: all-12-files-read-in-full-before-editing-two-genuine-bugs-and-one-stale-example-found-not-silently-fixed
    state: FINDING
    commit: 672ea439
    gate: "direct read of all 12 target files' full content and every
      cited error site in current source before any edit, plus targeted
      greps to trace each suspect finding to its actual runtime behavior
      rather than pattern-matching the mypy error-code label"
    check: "adapters/http/__init__.py read in full: confirmed the
      spawn message's own suspicion -- a try/except ImportError
      optional-FastAPI shim, the only module-level
      conditional-redefinition-as-fallback-stub shape anywhere in this
      codebase (grepped every other except ImportError site, all are
      function-local or a boolean flag, none redefine a public
      class/function at module level). _dev/run_local.py:16 traced:
      imports echo_text from quack_core.contracts.capabilities.demo,
      whose own __init__.py docstring says 'DO NOT export
      implementations -- they are for reference/testing only' and its
      __all__ lists only EchoRequest/VideoRefRequest; echo_text lives in
      _impl.py, never re-exported. config/tooling/logger.py:94 traced:
      imports log_teaching from quack_core.core.logging, whose own
      __init__.py __all__ lists only
      get_logger/configure_logger/LOG_LEVELS/LogLevel; log_teaching lives
      in core/logging/config.py:136, never re-exported. Both confirmed by
      grep: neither wrapper function is called anywhere else in the
      codebase, which is why the dead-at-runtime import has gone
      unnoticed -- no test exercises either path. core/serialization.py:196
      traced: is_dataclass(data) is True for both dataclass instances AND
      dataclass types (confirmed via Python's own documented semantics,
      not assumed), but dataclasses.asdict() accepts only instances and
      raises TypeError on a type argument at runtime; normalize_for_json's
      own data: Any parameter admits a dataclass type as a legal call, so
      this is a real reachable path, not a hypothetical. examples/
      toolkit_usage.py read in full: confirmed via quack_core/tools/
      __init__.py's own current docstring ('NEVER import from:
      quack_core.workflow.* (doesn't exist anymore)') that this example
      predates the current Doctrine-v3 tools API by a full architecture
      migration -- OutputFormatMixin, QuackToolLifecycleMixin,
      BaseQuackToolPlugin, and quack_core.workflow.output.YAMLOutputWriter
      do not exist in the current API surface at all; confirmed via grep
      this file is never imported by any test (examples/ is in the mypy
      target per Makefile:255 but has no dedicated test coverage)."
  - claim: 14-findings-fixed-8-files-established-idioms-matched-not-invented
    state: SHIPPED
    commit: 76f8db94
    gate: "make typecheck on branch quackverse-lint-mypy-backlog/round28-core-adapters,
      full depth, diffed against the fresh baseline with comm -23/-13 on
      full error logs"
    check: "adapters/http/dependencies.py (4x no-any-return): cast() on
      each Any-typed request.app.state.* attribute access to its
      function's own declared return type -- no existing precedent in
      adapters/ specifically, matched RULING-276's own established cast()
      idiom from this chain's prior round. config/utils.py:60
      (no-any-return): cast('T | None', current) at
      get_config_value's return, same idiom. config/models.py:49
      (call-overload + index, same line): LOG_LEVELS.get(LogLevel(
      level_name), ...) replacing the raw-string lookup -- matched the
      identical LogLevel(level_name) conversion idiom already used at
      core/logging/config.py:46 and config/tooling/logger.py:41 in this
      same codebase; verified via .venv/bin/python3 that
      LoggingConfig.VALID_LEVELS and LogLevel's own enum members are the
      identical 5-value set, so the conversion cannot raise given the
      field_validator's own prior guarantee. config/tooling/loader.py:64
      (assignment): declared updated: Mapping upfront so both branches
      (the dict-splat and the bare new_data) satisfy the same inferred
      type, instead of letting mypy narrow to dict from the first
      branch alone -- zero behavior change. tests/test_fs/
      test_standalone.py:30 (misc, generator return): added
      Generator[None, None, None] to the yield-based autouse fixture,
      matching tests/test_http/conftest.py's own identical existing
      idiom byte-for-byte. tests/test_config/test_models.py:292
      (method-assign): type: ignore[method-assign] on a deliberate
      class-method monkeypatch -- grepped 30+ existing precedents for
      this exact code across
      test_integrations/pandoc/test_pandoc_integration.py,
      test_service.py, test_pandoc_integration_full.py, and
      test_auth_provider.py before applying, matched their style exactly.
      tests/test_adapters/test_http_adapter.py:50 (arg-type): cast(
      Callable[[EchoRequest], EchoResponse], echo_operation) -- traced
      core/registry.py's invoke_operation first: it has its own runtime
      dict-branch (isinstance(result, dict): validates against
      response_model directly) that already handles echo_operation's
      real dict[str, Any] return correctly, so the cast documents
      intentional, working looseness rather than papering over a type
      bug; this file already imports cast and uses it at the module's
      own top for its response model, matched that style. adapters/
      http/__init__.py (2x misc + 1x no-redef): after confirming no
      existing type: ignore[misc]/[no-redef] precedent anywhere in this
      codebase (grepped), applied type: ignore[misc] to both stub
      function defs and type: ignore[no-redef] to the stub class, each
      with a citation comment explaining the shim's own two-branch shape
      is inherently what triggers both codes -- not a fixable type gap,
      matching this codebase's own established type: ignore[code] +
      comment style seen elsewhere (pandoc/service.py:205,
      github/service.py:541). Full diff: comm -23 shows exactly these 14
      findings cleared; comm -13 (new) is EMPTY -- zero new findings
      introduced. 190 -> 176 repo-wide (26-error cluster: 14 fixed, 12
      deliberately untouched -- 9 examples/toolkit_usage.py + 3 genuine
      bugs -- confirmed unmoved in the post-fix log, same lines, same
      messages)."
  - claim: all-four-gates-green-on-branch-pre-merge
    state: SHIPPED
    commit: 76f8db94
    gate: "make lint / make typecheck / make test-fast / make test
      (coverage), full depth, all four, run fresh on the branch worktree
      after all 14 fixes were committed"
    check: "make lint: GREEN, 0 errors. make typecheck: 176 errors / 61
      files (down from 190/69 repo-wide baseline, reconfirmed fresh in
      this same worktree before any edit). make test-fast: 1981 passed /
      4 skipped / 0 failed -- byte-identical to SOW-59/SOW-60's own
      main-branch citation, no regression. make test (coverage): 90.10
      percent, floor 90 percent reached -- up slightly from the 90.08
      percent baseline (not a concern: floor comfortably cleared; the
      small positive shift is consistent with this chain's own prior
      observation that a cast() wrap or annotation change can nudge the
      statement-count denominator slightly without any behavioral
      change -- no test was removed, none skipped, all edits are
      annotation/cast/type: ignore additions, zero new branches)."
  - claim: branch-committed-pushed-rebased-onto-current-origin-main-no-merge-attempted
    state: SHIPPED
    commit: 76f8db94
    gate: "git commit + git push -u origin <branch>; git fetch origin +
      git rev-parse origin/main + git merge-base --is-ancestor origin/main
      HEAD, run AFTER the push to confirm no drift since branching"
    check: "Single commit 76f8db94 on
      quackverse-lint-mypy-backlog/round28-core-adapters, 8 files changed
      (exactly the 8 files with a fixable finding -- confirmed via git
      status --short before staging), 32 insertions / 20 deletions.
      Pushed to origin/quackverse-lint-mypy-backlog/round28-core-adapters
      (new branch, tracking set up). Post-push fetch: origin/main still
      resolves to 672ea439 -- unmoved since this branch was cut from it,
      git merge-base --is-ancestor origin/main HEAD confirms true (no
      rebase needed). Per BOOT-SUBAGENT.md s4 and this chain's own
      SOW-59/round26 precedent, the merge into main was NOT attempted by
      this seat -- branch is landing-ready and handed off."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 56 (n:61) — round 28 core-adapters cluster shipped (190 → 176), 3 genuine bugs found, ruling requested

**Created:** 2026-08-17 — **Status:** RULING-REQUESTED — **Lifecycle:** HANDOVER — **Supersedes:** Rev 55 (n:60, round 26 closeout)

## 0 — charter and scope

Spawned directly by Master's task message (not a prior ruling in this chain — this is the
first round of a multi-stream fan-out across file-disjoint clusters of the ~190-error
mypy-strict surface, superseding the prior one-stream-per-round serial pattern to go
faster). Read RULING-274 (and its AMENDMENT re: RULING-275/276's trunk-landing
correction) and SOW-59/SOW-60 (round 26's own handover/closeout shape) per the task
message's own pointer, to match this chain's 27-round-plus established idiom style and
discipline before touching anything.

Scope: the **core-adapters** cluster — 26 mypy-strict findings across 12 files, verified
file-disjoint from every sibling stream's cluster by Master before spawning (confirmed
independently at this session's own start: `git worktree list` showed
`round27-1b-trial`, `round28-drive`, `round28-github`, `round28-llms` already active,
none touching this cluster's files):

```
examples/toolkit_usage.py
quack-core/src/quack_core/_dev/run_local.py
quack-core/src/quack_core/adapters/http/__init__.py
quack-core/src/quack_core/adapters/http/dependencies.py
quack-core/src/quack_core/config/models.py
quack-core/src/quack_core/config/tooling/loader.py
quack-core/src/quack_core/config/tooling/logger.py
quack-core/src/quack_core/config/utils.py
quack-core/src/quack_core/core/serialization.py
quack-core/tests/test_adapters/test_http_adapter.py
quack-core/tests/test_config/test_models.py
quack-core/tests/test_fs/test_standalone.py
```

## 1 — ground truth, reverified live before touching anything

`zeo --locate`/`--inbox quackverse-lint-mypy-backlog` run first from `org`, per boot
convention. Confirmed next `n: 61`, inbox 0 open questions.

`quackverse` main: `git status --short` clean, `HEAD`/`origin/main` both
`672ea43948d4716613a96d2b7eba4e5572330e3e`, exact match. Set up a fresh worktree per this
chain's standing convention (`git worktree add .claude/worktrees/lint-mypy-round28-core-adapters
-b quackverse-lint-mypy-backlog/round28-core-adapters 672ea439`), ran `make setup` (no
prior `.venv`), then **first act**: fresh `make typecheck`, filtered for exactly the 12
spawn-cited files — **26 errors**, byte-identical to the spawn message's own count, not
trusted on citation alone. Repo-wide: **190 errors / 69 files**, matching too.

## 2 — all 12 files read in full before editing; three genuine bugs and one stale example found, none silently "fixed"

Per the task's own explicit instruction ("read each error site directly in source before
fixing — do not pattern-match on the error-code label alone") and this chain's own
RULING-236 precedent, every file was read in full, and every suspicious finding traced to
its actual runtime behavior rather than assumed from the mypy message alone.

**`adapters/http/__init__.py`** — confirmed the spawn message's own suspicion exactly: a
`try: from .app import ... / except ImportError:` optional-FastAPI shim. Grepped every
other `except ImportError` site in `quack-core/src/` (a dozen-plus) — all are
function-local imports or a boolean flag; this is the only module-level
conditional-redefinition-as-fallback-stub shape anywhere in this codebase. No existing
`type: ignore[misc]`/`[no-redef]` precedent exists to match (grepped, zero hits) — this
codebase does use `# type: ignore[code]` with a citation comment elsewhere
(`pandoc/service.py:205`, `github/service.py:541`), so that style was matched rather than
invented.

**Two genuine bugs, same shape, same root cause class — missing re-export, `ImportError` at
runtime if actually invoked, uncaught because no test exercises either path:**

- **`_dev/run_local.py:16`** — `from quack_core.contracts.capabilities.demo import
  EchoRequest, echo_text`. Read `demo/__init__.py`: its own docstring says *"DO NOT export
  implementations — they are for reference/testing only"*, and `__all__` lists only
  `EchoRequest`/`VideoRefRequest`. `echo_text` lives in `demo/_impl.py`, never re-exported.
  This is a dev-only orchestration script (`_dev/`, not imported by anything else, not
  covered by any test) that would `ImportError` the moment it is actually run.
- **`config/tooling/logger.py:94`** — `from quack_core.core.logging import log_teaching as
  core_log_teaching`, inside a wrapper function `log_teaching()`. Read
  `core/logging/__init__.py`: `__all__` lists only
  `get_logger`/`configure_logger`/`LOG_LEVELS`/`LogLevel`. `log_teaching` lives in
  `core/logging/config.py:136`, never re-exported. Grepped every call site of this
  wrapper: **zero** — nothing in the codebase calls `config/tooling/logger.py`'s own
  `log_teaching`, which is exactly why this dead-at-runtime import has gone unnoticed.

**One genuine bug, a real behavioral edge case, not a mock/annotation gap:**

- **`core/serialization.py:196`** — `if is_dataclass(data): return asdict(data)`.
  `is_dataclass()` returns `True` for both a dataclass *instance* and a dataclass *type*
  (Python's own documented semantics — confirmed, not assumed). `asdict()` accepts only
  instances and raises `TypeError` at runtime if given a type. `normalize_for_json`'s own
  `data: Any` parameter makes passing a dataclass type a legal call from any caller's
  perspective — this is a reachable path, not a hypothetical, mypy's `arg-type` finding
  is correctly surfacing real behavior mypy's strict mode can see and a human reviewer
  might not.

**Per the task's own explicit instruction, none of these three were silently "fixed" as if
they were a mypy idiom.** They are named here, flagged in this SOW's frontmatter as a
ruling-request, the same escalation shape RULING-236 established for this chain when a
genuine bug surfaces mid-round rather than a type-annotation gap.

**`examples/toolkit_usage.py`** (9 of the 26 findings) — read in full. `quack_core.tools`'s
own current `__init__.py` docstring states explicitly: *"NEVER import from:
quack_core.workflow.* (doesn't exist anymore)"*. This example imports exactly that
(`from quack_core.workflow.output import YAMLOutputWriter`), plus `OutputFormatMixin`
and `QuackToolLifecycleMixin` (neither exists in the current `quack_core.tools` surface),
and calls `pre_run()`/`post_run()`/`initialize()` with signatures that don't match the
current `LifecycleMixin`/`BaseQuackTool` contracts. This is not a type-annotation gap — it
is a full architecture generation behind (pre-"Doctrine v3" per the current docstring's
own framing). Grepped: never imported by any test, which is why the drift went
unnoticed despite `examples/` being in the `make typecheck` target (`Makefile:255`). This
needs a rewrite against the current API or a removal decision — out of scope for a
minimal-diff mypy-backlog round, correctly left untouched rather than forced.

## 3 — 14 findings fixed, 8 files, established idioms matched not invented

| file | findings | idiom |
|---|---|---|
| `adapters/http/dependencies.py` | 4 (`no-any-return`) | `cast()` on each `Any`-typed `request.app.state.*` to its declared return type |
| `config/utils.py:60` | 1 (`no-any-return`) | `cast("T \| None", current)` |
| `config/models.py:49` | 2 (`call-overload`+`index`, same line) | `LogLevel(level_name)` conversion — matches existing identical idiom at `core/logging/config.py:46` / `config/tooling/logger.py:41` |
| `config/tooling/loader.py:64` | 1 (`assignment`) | `updated: Mapping` declared upfront for both branches |
| `tests/test_fs/test_standalone.py:30` | 1 (`misc`) | `Generator[None, None, None]` — matches `tests/test_http/conftest.py`'s identical idiom |
| `tests/test_config/test_models.py:292` | 1 (`method-assign`) | `# type: ignore[method-assign]` — matches 30+ existing precedents in this test suite |
| `tests/test_adapters/test_http_adapter.py:50` | 1 (`arg-type`) | `cast(Callable[[EchoRequest], EchoResponse], echo_operation)` — traced `invoke_operation`'s own runtime dict-branch first, confirmed this documents intentional working looseness |
| `adapters/http/__init__.py` | 3 (2×`misc` + 1×`no-redef`) | `# type: ignore[code]` + citation comment on the optional-dependency fallback shim, inherent to its own two-branch shape |

Full positive two-way diff (`comm -23`/`comm -13` on complete `make typecheck` logs,
baseline vs branch): exactly these 14 findings cleared, **zero** new findings introduced.
The remaining 12 (9 `examples/toolkit_usage.py` + 3 genuine bugs) confirmed unmoved —
same lines, same messages, in the post-fix log.

**Repo-wide: 190 → 176.**

## 4 — all four gates, green on the branch, pre-merge

Run fresh on the branch worktree (`.claude/worktrees/lint-mypy-round28-core-adapters`,
new `.venv` via `make setup`) after all 14 fixes were committed:

| gate | result |
|---|---|
| `make lint` | GREEN, 0 errors |
| `make typecheck` | **176 errors / 61 files** (down from 190/69 repo-wide) |
| `make test-fast` | 1981 passed / 4 skipped / 0 failed — byte-identical to SOW-59/60's own citation |
| `make test` (coverage) | **90.10%**, floor 90% reached — up slightly from the 90.08% baseline (not a concern; all edits are annotation/cast/`type: ignore` additions, zero new branches, zero tests removed or skipped) |

## 5 — branch state: committed, pushed, rebased onto current `origin/main`, merge NOT attempted

Single commit `76f8db94` on `quackverse-lint-mypy-backlog/round28-core-adapters`, 8 files
changed, 32 insertions / 20 deletions. Pushed to
`origin/quackverse-lint-mypy-backlog/round28-core-adapters`. Post-push fetch confirmed
`origin/main` unmoved at `672ea439`; `git merge-base --is-ancestor origin/main HEAD`
confirms true — no rebase needed.

**The merge into `main` was deliberately NOT attempted by this seat**, per
`BOOT-SUBAGENT.md` §4 and this chain's own round-26 precedent (SOW-59 §6): a stream lands
gated and landing-ready, and hands the merge off to Master or a seat with standing
trunk-landing authority — independent of what `check-trunk-guard.sh` itself mechanically
permits. Given multiple sibling round27/round28 streams are landing concurrently against
the same `main`, sequencing the actual merges is explicitly Master's call, not this
seat's.

## 6 — discipline ledger

- `zeo --locate`/`--inbox` run first, from `org`, per boot convention.
- Sibling-seat safety: `git worktree list` checked before creating this worktree —
  confirmed 4 other active worktrees (`round27-1b-trial`, `round28-drive`,
  `round28-github`, `round28-llms`), none touched.
- `git stash`: zero uses, not attempted.
- All 12 target files read in full before editing, all cited error sites traced to actual
  runtime behavior — not pattern-matched on the error-code label alone, per this task's
  own explicit instruction.
- Full positive two-way diff run (`comm -23`/`comm -13`), not inferred from arithmetic
  alone.
- All four gates re-run fresh, full depth, on the branch before claiming landing-ready.
- No merge, no rebase of a shared base, no trunk push attempted.
- Three genuine bugs found mid-round: **not** silently fixed as a mypy idiom, flagged
  here, ruling-requested — matching this chain's own RULING-236 precedent exactly.
- One file (`examples/toolkit_usage.py`) found to need a design decision beyond this
  round's own minimal-diff mandate — named explicitly, left untouched, not forced.
- Channel audit: all decisions and findings this session are filed in this SOW, not left
  in chat.

## 7 — resume pointer

This stream's own chartered cluster is complete on its fixable subset (14/26), verified,
landing-ready, standing down clean (`RELIEVED`). Status is `RULING-REQUESTED` because of
the 3 genuine bugs named in §2/next_three_acts — an open question that fences one
direction (do not silently patch these as mypy idioms) without halting the rest of this
work, per this session's own operating doctrine.

**Next acts, owed to Master / a ruling:**

1. Merge `quackverse-lint-mypy-backlog/round28-core-adapters` (HEAD `76f8db94`) into
   `main` `--no-ff` once sequenced against the other concurrent round27/round28 streams,
   gate a second time on `main` post-merge, then push.
2. A ruling adjudicates the 3 genuine bugs named in §2 — whether/how to fix
   `_dev/run_local.py` and `config/tooling/logger.py`'s missing re-exports, and
   `core/serialization.py`'s dataclass-type-vs-instance `asdict()` gap.
3. A future round or ruling decides `examples/toolkit_usage.py`'s fate (rewrite against
   current Doctrine-v3 `quack_core.tools` API, or remove) — its 9 findings are untouched
   by this round.

After this branch (and its siblings) land, `quackverse` main's mypy-strict count should
be re-verified fresh, not assumed — same discipline this chain has held every round.

— quackverse-lint-mypy-backlog, round 28 (core-adapters), 2026-08-17
