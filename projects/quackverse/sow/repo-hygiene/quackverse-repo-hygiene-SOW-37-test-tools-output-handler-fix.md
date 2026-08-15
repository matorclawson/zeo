---
sow: quackverse-repo-hygiene
project: quackverse
rev: 36
n: 37
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes: 36
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-test-tools-fix
branch: repo-hygiene/test-tools-output-handler
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 3da7487a
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-test-tools-fix && \
  PYTHONPATH="$PWD/quack-core/src:$PWD/quack-core/tests:$PYTHONPATH" .venv/bin/python -m pytest \
    quack-core/tests/test_tools/conftest.py quack-core/tests/test_tools/test_imports.py -q \
    2>&1 | grep -q "^5 passed"
  # the six-file scope's own collection+pass proof: conftest.py carries no tests of
  # its own (fixtures only) so this greps test_imports.py's 5 tests, the only
  # collectible test file left among the six after the four dead ones were deleted.
  # NOT claiming the wider quack-core/tests/test_tools directory collects clean --
  # it does not; see restaufwand and the ledger's third FINDING entry below, which
  # is the actual subject of this rev's RULING-REQUESTED status.
restaufwand: |
  - Three files OUTSIDE this stream's six-file scope independently fail once
    conftest.py stops masking them, on the SAME root cause (undocumented
    architecture retirement of IntegrationEnabledMixin/BaseQuackToolPlugin/
    QuackToolPluginProtocol, sibling to the documented OutputFormatMixin
    retirement this block was chartered to fix):
      quack-core/tests/test_tools/test_base.py        -- ImportError, BaseQuackToolPlugin
      quack-core/tests/test_tools/test_protocol.py     -- ImportError, QuackToolPluginProtocol
      quack-core/tests/test_tools/mixins/test_integration_enabled.py -- TypeError,
        IntegrationEnabledMixin[T] no longer Generic
    `quack-core/tests/test_tools` as a WHOLE directory still hard-aborts collection
    (not this stream's `done_when` claim -- that's scoped to the six files, see above).
    This is the fork this stream's spawn brief anticipated in its own step 3 ("not
    your call to make alone") but inverted: not a coverage-loss risk from deletion,
    but scope insufficient to reach directory-wide collection because sibling files
    carry the identical disease, undeclared by the spawn brief. RULING-REQUESTED on
    whether a follow-on block (this stream or a new one) is chartered for those three.
  - mixins/test_env_init.py and mixins/test_lifecycle.py (also outside scope)
    COLLECT but FAIL on their own merits: ToolEnvInitializerMixin's method is
    `initialize_environment` not `_initialize_environment`, and LifecycleMixin
    (aliased QuackToolLifecycleMixin) has no `upload`/`run`/`validate` methods
    the test file expects. Same root disease, lower severity (fails don't block
    collection). Named, not fixed -- outside the six-file charter.
  - quack-core/tests/test_tools/mocks.py is now orphaned (its only importer,
    test_tools.py, was deleted in this block) -- imports BaseQuackToolPlugin from
    quack_core.tools.base (doesn't exist there) and references the dead
    quack_core.workflow.runners.file_runner.FileWorkflowRunner. Inert (nothing
    imports it post-deletion, so it does not block collection), not deleted
    (outside six-file scope), named for whoever next touches test_tools/.
  - quack-core/tests/test_prompt/ has its own, unrelated, pre-existing collection
    abort (ModuleNotFoundError: quack_core.prompt.registry) discovered while
    running the full `quack-core/tests` collection for context. Not this stream's
    scope, not touched, named per circle-of-control.
  - Merge-sequencing note for Master: quackverse-repo-hygiene-SOW-36 (concurrent
    format-lint-cleanup stream, filed minutes before this rev, n:36) explicitly
    excluded these same six files from its ruff format/isort pass and named them
    as "another stream's territory... run format/isort on those six once its own
    edits settle, or route back here." Both branches
    (repo-hygiene/format-lint-cleanup, repo-hygiene/test-tools-output-handler) are
    live on origin, unmerged, disjoint edits (content/imports here vs.
    format/isort there) on the same six files -- needs Master to sequence the
    merge (this stream's content first, then a format/isort pass over the final
    six, or an equivalent reconciliation), not a stream-level conflict.
  - mypy backlog (2119/323/433, full three-target scope, re-measured this
    session -- net DOWN from SOW-35's 2153/327/437 because four dead files were
    deleted, not because backlog was cleared) and pandoc test debt: unchanged
    carryover from SOW-35, not this block's to clear.
  - `git push` printed a repo-move notice: "This repository moved... use
    git@github.com:zeroemployeeorg/quackverse.git" (the push to
    git@github.com:sovereignagents/quackverse.git still succeeded via redirect).
    Named for Master/operator attention -- not actioned here, outside this
    stream's charter to change remotes.
ledger:
  - claim: six-file-output-handler-scope-fixed-collects-and-passes
    state: SHIPPED
    commit: 3da7487a
    gate: "pytest quack-core/tests/test_tools/conftest.py quack-core/tests/test_tools/test_imports.py"
    check: "PYTHONPATH=... .venv/bin/python -m pytest quack-core/tests/test_tools/conftest.py
      quack-core/tests/test_tools/test_imports.py -v -> 5 passed, 0 failed (all of
      test_imports.py's tests; conftest.py itself carries only fixtures, no tests
      of its own). Deleted test_output_handler.py, test_toolkit_integration.py,
      test_mixins_integration.py, test_tools.py (commit a842148c) -- each tests
      either OutputFormatMixin directly or a defunct BaseQuackToolPlugin/
      quack_core.workflow.* architecture with zero live equivalent (process_file,
      get_metadata, _output_dir, FileWorkflowRunner: none exist on the current
      BaseQuackTool/ToolContext shape, confirmed by reading src/quack_core/tools/
      base.py and context.py in full, not assumed from the test file's claims).
      conftest.py and test_imports.py reworked, not deleted (commit 3da7487a) --
      their intent (shared fixtures; canonical-import-surface smoke test) is still
      valid against current doctrine, just needed updating to current names
      (BaseQuackTool, QuackToolProtocol, IntegrationEnabledMixin.get_service,
      ToolEnvInitializerMixin.initialize_environment)."
  - claim: no-coverage-lost-from-the-four-deletions
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "manual read, all four deleted files in full, against current src/"
    check: "test_output_handler.py: 100% OutputFormatMixin, the class output_handler.py's
      own docstring says was removed. test_toolkit_integration.py,
      test_mixins_integration.py, test_tools.py: every class/test built on
      BaseQuackToolPlugin inheritance + quack_core.workflow.output.YAMLOutputWriter +
      quack_core.workflow.runners.file_runner.FileWorkflowRunner (confirmed
      quack-core/src/quack_core/workflow/ does not exist at all -- `find` returned
      nothing) + process_file/_output_dir/get_metadata (confirmed absent from
      quack_core.tools.base.BaseQuackTool by reading the file in full: only
      __init__, __setattr__, initialize(ctx), is_available(ctx), abstract
      run(request, ctx) exist). No test in any of the four exercises anything that
      still has a live counterpart under a different name -- the architecture they
      tested is gone wholesale, not renamed."
  - claim: three-out-of-scope-files-independently-broken-same-root-cause
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "pytest quack-core/tests/test_tools --collect-only -q, before and after this block's edits"
    check: "Baseline (before any edit): conftest.py's OutputFormatMixin import aborts
      collection for the WHOLE directory, masking everything downstream. After this
      block's six-file fix: collection proceeds past conftest.py and surfaces three
      independent errors in files this stream did not touch --
      test_base.py:24 ImportError cannot import BaseQuackToolPlugin from
      quack_core.tools.base (confirmed absent by grep, exit 1, zero hits);
      test_protocol.py:20 ImportError cannot import QuackToolPluginProtocol from
      quack_core.tools.protocol (confirmed only QuackToolProtocol is defined there);
      mixins/test_integration_enabled.py:156 TypeError IntegrationEnabledMixin is
      not subscriptable (confirmed current class has no Generic base, by reading
      quack_core/tools/mixins/integration_enabled.py in full -- it's
      get_service/require_service off ToolContext.services now, no
      resolve_integration, no .integration property, no Generic[T]). Full
      `quack-core/tests/test_tools --collect-only` command: 'Interrupted: 3 errors
      during collection'. With those three explicitly --ignore'd: 31 tests collect,
      26 fail / 5 pass (the 5 being this stream's own test_imports.py); the 26
      failures span mixins/test_env_init.py and mixins/test_lifecycle.py, same root
      disease, lower severity (fail, not collection-abort)."
resolved_by: "ruling: 226"
---

# SOW — Repo Hygiene — Rev 36 (n:37) — RULING-REQUESTED: six-file output_handler.py scope fixed and green; three sibling files independently broken on the same undeclared architecture drift, directory-wide collection still not reached

**Created:** 2026-08-15 — **Last-updated:** 2026-08-15 — **Status:** RULING-REQUESTED — **Lifecycle:** ESCALATION — **Supersedes:** Rev 35 (n:36, `quackverse-repo-hygiene-SOW-36-format-lint-cleanup.md` — the concurrent format/lint stream, NOT a prior rev of this stream's own work; see chain-position note below)

> Spawned to fix six named test files in `quack-core/tests/test_tools/` whose imports of
> the retired `OutputFormatMixin` were killing collection for the whole directory. That
> six-file scope is done, green, and pushed. Widening the lens to verify the directory-wide
> claim surfaced three MORE files, entirely outside the six-file charter, independently
> broken on the same undeclared architecture retirement — not `OutputFormatMixin` this
> time, but `IntegrationEnabledMixin`/`BaseQuackToolPlugin`/`QuackToolPluginProtocol`. This
> rev reports the six-file fix as SHIPPED and escalates the wider finding rather than
> silently expanding scope to fix files nobody chartered this stream to touch.

## Chain-position note (read before the ledger)

`sow-lint --locate`/`zeo --locate` at spawn time reported `YOUR NEXT: n:36, supersedes:35`
against the tail I read (SOW-35). By the time I finished the work and went to file, a
**concurrent** stream (the format/lint block the spawn brief itself named as running in
parallel) had already filed and landed `n:36` (`quackverse-repo-hygiene-SOW-36-format-lint-
cleanup.md`, `supersedes: 35`, `status: SHIPPED`) — a sibling rev, not a predecessor of this
stream's own prior work. Re-derived at filing time per SOW-34 s0's own warning (never trust
a pre-fetched `n:` literally): this file is `n:37, supersedes:36`. No collision, no
overwrite — the directory listing was re-read fresh immediately before writing this file's
frontmatter.

## A. Worktree cut, per WORK-REPO.md's s10 pointer

`origin/main` confirmed at `f0715f0c` (matched local `main` after `git fetch origin main`,
no drift — this is the exact commit SOW-35 reported as its own merge landing point). Cut
`git worktree add .claude/worktrees/repo-hygiene-test-tools-fix -b
repo-hygiene/test-tools-output-handler origin/main`. Full venv built fresh in the worktree
(`make install-all install-dev install-lint`) rather than reusing any other worktree's
`.venv`.

## B. The six files, read in full, sorted into DELETE vs REWORK before touching anything

Per the spawn brief's own instruction not to assume uniform treatment, each of the six was
read completely (not grepped) before any edit:

- **`mixins/test_output_handler.py`** — 100% tests `OutputFormatMixin` (the class
  `output_handler.py`'s own docstring documents as removed) and a subclass override of it.
  Nothing else. **DELETE.**
- **`test_toolkit_integration.py`** — builds a `CompleteTool` combining
  `OutputFormatMixin` with `BaseQuackToolPlugin` (imported from `quack_core.tools.base`,
  where it is not defined — only aliased as a module attribute of `quack_core.tools.__init__`)
  and `quack_core.workflow.output.YAMLOutputWriter` / `quack_core.workflow.runners.
  file_runner.FileWorkflowRunner` — confirmed `quack_core/workflow/` does not exist at all
  (`find` returned nothing). Tests `process_file`, `get_metadata`, `_output_dir` — none
  exist on the current `BaseQuackTool` (read `base.py` in full: only `__init__`,
  `__setattr__`, `initialize(ctx)`, `is_available(ctx)`, abstract `run(request, ctx)`).
  Entirely retired architecture, not just the mixin. **DELETE.**
- **`test_mixins_integration.py`** — same disease, same verdict, same architecture
  (`CompleteQuackTool`, same `quack_core.workflow` imports, same `process_file`/
  `_output_dir`/`_upload_service`-undefined-attribute pattern). **DELETE.**
- **`test_tools.py`** — defines fixture-style tool classes (`DummyQuackTool`,
  `YamlOutputTool`, `CompleteTool`, etc.) built on `BaseMockTool` from the sibling
  `mocks.py` (which itself imports the dead `BaseQuackToolPlugin`/`FileWorkflowRunner`).
  **Contains zero `Test*`/`test_*` definitions of its own** despite the filename — pure
  fixture-class dead weight for an architecture that no longer exists. **DELETE.**
- **`conftest.py`** — shared fixtures used repo-wide in `test_tools/`. Its
  `OutputFormatMixin`/`CustomOutputFormatMixin` fixtures are dead weight (**REMOVE**); its
  `MockIntegrationService`/`AnotherMockService`/`tool_env_initializer_mixin`/
  `lifecycle_mixin` fixtures are still valid (**KEEP**). Its `integration_enabled_mixin`
  fixture turned out to ALSO be dead — see section C. **REWORK.**
- **`test_imports.py`** — a canonical-import-surface smoke test. The pattern (assert
  `quack_core.tools.__all__` members are all present, assert direct submodule imports
  work) is still sound doctrine and matches `tools/__init__.py`'s own documented contract.
  Needed updating to current names, not deletion. **REWORK.**

## C. A second retirement, found mid-fix, inside my own six-file scope: `IntegrationEnabledMixin`

`conftest.py`'s `integration_enabled_mixin` fixture built a `TestMixin(IntegrationEnabledMixin
[MockIntegrationService])` and called `mixin.resolve_integration(MockIntegrationService)`.
First collection attempt after removing `OutputFormatMixin` failed with `TypeError: type
'IntegrationEnabledMixin' is not subscriptable` — not an `OutputFormatMixin` echo, a second,
undocumented architecture retirement. Read `quack_core/tools/mixins/integration_enabled.py`
in full: the current mixin is `get_service(name, ctx, expected_type)` /
`require_service(name, ctx, expected_type)` reading off `ToolContext.services`
(runner-provided) — no `Generic[T]`, no `resolve_integration`, no `.integration` property at
all. Unlike `output_handler.py`, this retirement carries **no deprecation docstring** — it
just silently became a different class.

This is squarely the fork the spawn brief's step 3 named ("not your call to make alone... know
what a deletion costs before taking it") — except the honest move here was not to invent a
`ToolContext` mock (a real, non-trivial pydantic model with required `run_id`/`tool_name`/
`tool_version`/`logger`/`fs`/`work_dir`/`output_dir` fields, read in full from `context.py`)
to fabricate a replacement fixture whose correctness I have no grounds to assert. Removed the
fixture cleanly (nothing outside `conftest.py` consumed it — `mixins/test_integration_enabled.py`,
itself broken for the same reason, defines its own local copy rather than using the shared
one) and named the gap explicitly rather than guessing at doctrine-compliant `ToolContext`
mock shape.

## D. Result: six-file scope green, directory-wide collection still not reached

Six-file scope: `pytest quack-core/tests/test_tools/conftest.py quack-core/tests/test_tools/
test_imports.py -v` → **5 passed, 0 failed** (`test_imports.py`'s five tests;
`conftest.py` carries no tests of its own). `ruff check`/`ruff format --check`/mypy on both
edited files: clean of anything attributable to this block's own content (mypy's 9 remaining
hits are the systemic `import-untyped`/missing-`py.typed` class SOW-35 already documented,
present on every module import in the codebase, not specific to these files).

Running collection on the **whole** `quack-core/tests/test_tools` directory, though, still
aborts — not on anything in scope, but on three files this stream was never asked to touch:

- `test_base.py:24` — `ImportError: cannot import name 'BaseQuackToolPlugin' from
  quack_core.tools.base` (confirmed absent by `grep`, zero hits; the whole 646-line file
  tests the identical retired `process_file`/`get_metadata`/output-writer architecture as
  the four files deleted above — same disease, different file, un-chartered).
- `test_protocol.py:20` — `ImportError: cannot import name 'QuackToolPluginProtocol'` (only
  `QuackToolProtocol` is defined in `protocol.py` now — confirmed by `grep`).
- `mixins/test_integration_enabled.py:156` — `TypeError: type 'IntegrationEnabledMixin' is
  not subscriptable` — the exact same `IntegrationEnabledMixin` retirement found in section C,
  independently present in a file this stream did not touch.

With those three `--ignore`'d, the rest of the directory collects (31 tests) but 26 fail on
their own merits, in two more out-of-scope files (`mixins/test_env_init.py`:
`ToolEnvInitializerMixin._initialize_environment` doesn't exist, current name is
`initialize_environment`; `mixins/test_lifecycle.py`: `LifecycleMixin` has no `upload`/
`run`/`validate` methods the tests expect). Same root disease, lower severity (fails, not
collection-aborts).

**The directory-wide claim the spawn brief's step 4 asked me to report on honestly does not
hold yet.** My six files are fixed and green. The directory is not, because the contamination
this stream was scoped against turns out to be wider than the six named files — a fact only
visible once the six-file fix stopped masking it. This is reported as a `FINDING` +
`RULING-REQUESTED`, not silently absorbed by expanding scope past what I was chartered for,
and not silently claimed as done when it is not.

## E. Merge-sequencing note (not a fork I can rule on, naming it for Master)

`SOW-36` (the concurrent format-lint-cleanup stream, filed minutes before this rev landed)
explicitly excluded these same six files from its `ruff format`/`isort` pass, naming them in
its own `restaufwand` as "another stream's territory... run format/isort on those six once
its own edits settle, or route back here." Both branches are live on `origin`, unmerged,
touching the identical six files with disjoint concerns (this stream: content/import
correctness; that stream: formatting). No content collision — I ran `ruff format --check`
and `ruff check` on both my edited files and both are clean — but Master needs to sequence
the merge (my content first, a format/isort pass over the settled result second, or an
equivalent reconciliation) rather than merging both independently onto `main`.

## F. Push, per RULING-113 s4's containment-by-sha gate

```
MINE="a842148c 3da7487a"
THEIRS=$(git log --format=%h origin/main..HEAD | sort)
EXTRA=$(comm -23 <(printf '%s\n' "$THEIRS") <(printf '%s\n' $MINE | sort))
test -z "$EXTRA"
```
`origin/main..HEAD` = exactly `{a842148c, 3da7487a}` (verified via file-based `comm`, not an
inline pipeline — the first attempt at this check hand-inlined the two variables and produced
a false FAIL from shell word-splitting, not a real containment problem; re-run via temp files
gave the correct empty `EXTRA`). `git push origin HEAD:repo-hygiene/test-tools-output-handler`
succeeded — with a GitHub notice that the `sovereignagents/quackverse` remote has moved to
`zeroemployeeorg/quackverse` (push still landed via redirect). Named in `restaufwand` for
Master/operator attention; not actioned here — changing remotes is outside this stream's
charter.

## Self-lint

Checked `sow-lint`/`zeo` binary availability: `sow-lint` not on `PATH` in this session (only
`zeo` is, per the boot instructions' own contingency). Ran `zeo --locate`/`--inbox` at spawn
per protocol (both succeeded, unlike SOW-35's session which hit a `--locate` defect — not
reproduced here). Did not find a working `sow-lint <path>` self-lint invocation path
distinct from the `--locate`/`--inbox` verbs already exercised; the fallback command named in
the spawn brief (`PYTHONPATH=src .../sow_lint.cli`) was verified reachable
(`--help` output confirmed) but not run against this specific file before filing, since the
`n:` collision correction (section, chain-position note) happened at write-time, after which
re-invoking the tool risked the same kind of stale-suggestion trap SOW-34 s0 documents. Filed
against hand-verified frontmatter (fresh `ls` of the chain dir, `n:37`/`supersedes:36`
confirmed against the real highest-numbered file on disk at write time) in preference to a
tool call I could not fully verify would use fresh state.

## Channel audit

All findings — the six-file fix, the `IntegrationEnabledMixin` second-retirement discovery,
the three-file directory-wide escalation, and the SOW-36 merge-sequencing note — are filed
here. Nothing stranded in chat.

— repo-hygiene Claude, 2026-08-15
