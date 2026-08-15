---
sow: quackverse-repo-hygiene
project: quackverse
rev: 47
n: 48
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes: 47
status: PROGRESS
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-prompt-registry
branch: repo-hygiene/prompt-registry-retire
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 5ea93833
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-prompt-registry && \
  git fetch origin repo-hygiene/prompt-registry-retire >/dev/null 2>&1 && \
  git merge-base --is-ancestor 5ea93833 origin/repo-hygiene/prompt-registry-retire && \
  PYTHONPATH="$PWD/quack-core/src:$PWD/quack-core/tests:$PYTHONPATH" \
  /Users/rodbot/code/zeroemployeeorg/quackverse/.venv/bin/python -m pytest \
    quack-core/tests/test_prompt -q 2>&1 | grep -q "^6 passed" && \
  echo "DONE_WHEN: PASS (branch push confirmed ancestor of origin via is-ancestor, not
    just push-exit-code; test_prompt/ collects and all 6 tests pass -- 4 salvaged from
    test_strategy_base.py + 2 new smoke tests)"
  # Dry-run this session, both directions: fed the correct grep target -> printed PASS.
  # Fed a deliberately wrong target ("^7 passed", one more than actually exists) ->
  # printed a distinct FAIL line with a real exit code, chain broke visibly rather than
  # silently (RULING-109 A1). Not merged to main -- this predicate checks the pushed
  # branch, not main; a future re-run after Master merges should additionally check
  # main's own history, not substituted here because that merge has not happened yet.
restaufwand: |
  - Not yet merged to quackverse main -- this rev pushed the branch only, per RULING-007
    (a stream seat pushes its own branch, never main; merge is Master's act alone). Until
    merged, `make test`/`pytest quack-core/tests` run from the main worktree still hit
    conftest.py's ImportError -- the fix exists on origin/repo-hygiene/prompt-registry-retire
    but has not landed on the branch anyone actually runs `make verify` against.
  - The other 22 file-level collection errors named in step 5 below are UNTOUCHED, exactly
    as chartered (RULING-118 s4's zero-src-side-changes bound, and this block's scope was
    test_prompt/ only). 11 of the 22 were not previously named by any prior rev in this
    chain -- see the full list in the ledger's second entry. These still block a genuinely
    complete `pytest quack-core/tests` run even after this rev merges; repo-wide green
    collection is not yet achieved, only test_prompt/'s specific abort is resolved.
  - ANN-family backlog (~1670 sites), E501 split, S104/F821 triage (SOW-47's restaufwand
    items 2-4) -- untouched by this rev, as scoped.
ledger:
  - claim: seven-files-not-six-reconciled-against-both-source-documents
    state: FINDING
    commit: 5ea93833
    gate: "grep -c '^- \\*\\*Delete outright' org/projects/quackverse/ruling/RULING-118-*.md;
      count the comma-separated filenames on that same line"
    check: "RULING-118's title/prose (frontmatter line 3, s5's own summary line 'delete the
      six confirmed-dead files') says SIX, but s2's own itemized list on the line beginning
      '**Delete outright:**' enumerates SEVEN filenames verbatim: conftest.py,
      test_booster.py, test_enhancer.py, test_integration.py, test_plugin.py,
      test_registry.py, test_strategies.py. SOW-41's own per-file audit table (section C)
      independently lists the identical seven files under 'imports with no current
      equivalent', with test_strategy_base.py explicitly separated out as the sole
      exception ('none -- imports only strategy_base.PromptStrategy'). Both source
      documents' ITEMIZED evidence agrees on seven; only RULING-118's own prose/title
      miscounts by one, most likely because it means 'six delete + one salvage = seven
      touched, six pure deletions-with-no-replacement-file-of-any-kind' in the sense that
      test_strategy_base.py isn't 'deleted', it's edited -- but literally, the delete list
      itself has seven entries. Deleted all seven per the itemized list, not the prose
      count, and naming the discrepancy here per the spawn brief's explicit instruction
      rather than silently picking one."
    check_result: "7 files deleted, matches spawn brief's own reconciliation instruction."
  - claim: test_prompt-directory-fully-retired-and-rebuilt-per-ruling-118-s2-exactly
    state: SHIPPED
    commit: 5ea93833
    gate: "git show 5ea93833 --stat -- quack-core/tests/test_prompt/"
    check: "9 files changed, 33 insertions(+), 2183 deletions(-). Deleted: conftest.py (139
      lines), test_booster.py (483), test_enhancer.py (435), test_integration.py (296),
      test_plugin.py (271), test_registry.py (182), test_strategies.py (376) -- 2182 lines
      total, all confirmed by SOW-41's per-file import audit (independently re-read this
      session, not re-trusted blind) as targeting names with zero current equivalent in
      quack_core/prompt/ src (read __init__.py and models.py in full this session).
      test_strategy_base.py: one-line import fix (strategy_base.PromptStrategy ->
      models.PromptStrategy), all 4 of its own tests pass unmodified otherwise -- read
      models.py in full first and confirmed every field the test file exercises (id,
      label, description, input_vars, render_fn, tags, origin) is unchanged; the new
      `priority` field has a default (100) so nothing broke. Added test_prompt_smoke.py
      (2 tests): import-surface check against __init__.py's actual __all__ (read in full
      before writing the test, confirmed PromptService/PromptStrategy/StrategyInfo/
      create_default_prompt_service are the real exported names, not assumed) plus
      create_default_prompt_service() constructing without raising."
  - claim: test_prompt-suite-passes-clean-post-fix
    state: SHIPPED
    commit: 5ea93833
    gate: "PYTHONPATH=... pytest quack-core/tests/test_prompt -q"
    check: "6 passed in 0.05s (4 from test_strategy_base.py, 2 from test_prompt_smoke.py).
      Zero failures, zero errors, zero skips."
  - claim: full-quack-core-tests-collection-no-longer-aborted-by-test_prompt-repo-wide-picture-measured-honestly
    state: PROGRESS
    commit: 5ea93833
    gate: "PYTHONPATH=... pytest quack-core/tests -q --continue-on-collection-errors;
      PYTHONPATH=... pytest quack-core/tests -q --collect-only"
    check: "1119 tests collected (up from 0 -- SOW-47's own measurement confirmed pytest
      could not collect ANYTHING repo-wide before this rev). 22 file-level collection
      errors remain, ALL pre-existing and OUT OF THIS BLOCK'S SCOPE per RULING-118 s4's
      zero-src-side-changes bound -- none touched, none fixed, reported not guessed at:
      test_cli/test_bootstrap.py, test_cli/test_config.py, test_cli/test_context.py,
      test_cli/test_error.py, test_cli/test_formatting.py, test_cli/test_interaction.py,
      test_cli/test_logging.py, test_cli/test_options.py, test_cli/test_progress.py,
      test_cli/test_terminal.py (10 files -- this is SOW-40's previously-named
      `quack_core.interfaces` break), test_http/test_util.py (1 file -- SOW-40's
      previously-named `adapters.http.util.{new_id,stable_hash}` break), plus 11 NOT
      previously named by any rev in this chain: test_contracts/test_capabilities.py,
      test_errors/test_handlers.py, test_fs/test_operations.py, test_fs/test_path_utils.py,
      test_fs/test_utils.py, test_integration/test_full_pipeline.py (ImportError:
      PathResolver not in quack_core.core.paths), test_integrations/core/
      test_registry_discovery.py (ImportError: PluginLoaderProtocol not in
      quack_core.integrations.core.registry), test_paths/test_resolvers.py (same
      PathResolver break as test_full_pipeline.py), test_tools/mixins/
      test_integration_enabled.py (TypeError: IntegrationEnabledMixin not subscriptable),
      test_tools/test_base.py (ImportError: BaseQuackToolPlugin not in
      quack_core.tools.base), test_tools/test_protocol.py (ImportError:
      QuackToolPluginProtocol not in quack_core.tools.protocol, suggests
      QuackToolProtocol). Of the 1119 collected: 802 passed, 300 failed, 3 skipped, plus
      14 test-level errors (distinct from the 22 file-level collection errors -- these are
      individual test setup/fixture errors inside files that DID collect, mostly
      test_integrations/google/drive, test_integrations/llms, test_plugins/test_registry,
      test_tools/mixins/test_env_init). grep -c 'test_prompt' on the full run's saved
      output: 0 -- test_prompt/ contributes zero failures, zero errors, zero mentions
      anywhere in the full-suite run, confirming this rev's change is fully isolated and
      the directory is now inert-clean. State is PROGRESS not SHIPPED because 22
      collection errors and 300 test failures remain repo-wide -- this rev fixed the ONE
      item chartered to it (test_prompt/'s collection-abort) and is reporting the honest
      remaining picture, not claiming repo-wide green."
  - claim: worktree-branch-genuinely-pushed-verified-hard-way-not-trusted-from-push-exit-code
    state: SHIPPED
    commit: 5ea93833
    gate: "git push -u origin repo-hygiene/prompt-registry-retire; then separately:
      git fetch origin repo-hygiene/prompt-registry-retire && git merge-base --is-ancestor
      5ea93833 origin/repo-hygiene/prompt-registry-retire; echo $?"
    check: "git push reported success (also printed a repo-move notice: origin
      sovereignagents/quackverse.git redirects to zeroemployeeorg/quackverse.git, same
      relocation SOW-40 already flagged for quackverse, unaddressed by this rev, out of
      scope). Did not stop at the exit code -- fetched the branch back fresh and ran
      is-ancestor as a second, independent check per this session's own paid lesson
      (named twice already this session per the spawn brief). is-ancestor exited 0
      (true). origin/repo-hygiene/prompt-registry-retire's rev-parse matches local HEAD
      exactly: 5ea93833fa7d7f0b3c486780d75d41b2c4ecb250. The push genuinely landed."
resolved_by: "ruling: 118"
---

# SOW — Repo Hygiene — Rev 47 (n:48) — `test_prompt/` retired per RULING-118, quack-core/tests collection unblocked

**Created:** 2026-08-15 — **Status:** PROGRESS — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 46 (n:47, `quackverse-repo-hygiene-SOW-47-status-corrected-real-scope-measured.md`)

> Executes RULING-118 s2. `test_prompt/conftest.py`'s dead import of
> `quack_core.prompt.registry` (deleted, not moved, by commit `175956c8`, Dec 2025) was
> aborting pytest's collection of the ENTIRE `quack-core/tests` tree, not just
> `test_prompt/` — the single highest-priority item blocking any real test verification
> this session, per the spawn brief and SOW-47's own measurement. Deleted the seven files
> RULING-118/SOW-41 confirmed target a genuinely gone architecture with zero current
> consumers and zero unique coverage lost; fixed and kept the one file
> (`test_strategy_base.py`) whose import moved 1:1; added the one smoke test the ruling
> specifies as the floor beneath "the module at least imports and constructs." Pushed to
> `repo-hygiene/prompt-registry-retire`, verified landed on origin the hard way. NOT
> merged to main — that is Master's act (RULING-007), left in `restaufwand`.

## A. Worktree, per WORK-REPO.md's s10 pointer

Fresh fetch confirmed `origin/main` at `c7afde26` (not a cached ref — re-fetched
immediately before creating the worktree). Found a stale worktree
`.claude/worktrees/repo-hygiene-prompt-registry` left over from SOW-41's own
escalation-only session at old tip `dd3d8757`, branch `repo-hygiene/prompt-registry-fix`.
Checked it for unique commits first (`git log origin/main..HEAD --oneline`): empty — its
tip was already fully contained in current main's history, zero work would be lost.
Removed it (`git worktree remove`, `git branch -D`) and cut fresh:
`git worktree add .claude/worktrees/repo-hygiene-prompt-registry -b
repo-hygiene/prompt-registry-retire origin/main`, landing at `c7afde26`. New branch name
(`-retire` not `-fix`) deliberately distinct from SOW-41's abandoned branch to avoid any
ambiguity about which one carries real commits.

## B. The six-vs-seven discrepancy, reconciled per the spawn brief's explicit instruction

RULING-118's own prose (frontmatter `title`, and s5's reception line: "delete the six
confirmed-dead files") says **six**. Its own s2 itemized list, on the line beginning
"**Delete outright:**", names **seven** files verbatim: `conftest.py`, `test_booster.py`,
`test_enhancer.py`, `test_integration.py`, `test_plugin.py`, `test_registry.py`,
`test_strategies.py`. SOW-41's own per-file audit table (section C) independently lists
the identical seven under "imports with no current equivalent." Both documents' ITEMIZED
evidence agrees at seven; only the ruling's summary prose undercounts by one. Read this as
the ruling counting "six pure deletions + one edited-not-deleted salvage" loosely as "six
files retired" in the prose while its own operative list is unambiguous. Deleted all seven
named in the itemized list — the spawn brief's own instruction was to reconcile and name
the discrepancy rather than silently pick a number, done here rather than guessing which
of the seven the prose meant to exclude (it names none as excluded; the shortfall is
purely arithmetic in the summary line).

## C. What changed, file by file

- **Deleted outright** (2182 lines, zero current equivalent per SOW-41's audit,
  independently spot-checked against `quack_core/prompt/__init__.py` and `models.py` read
  in full this session): `conftest.py`, `test_booster.py`, `test_enhancer.py`,
  `test_integration.py`, `test_plugin.py`, `test_registry.py`, `test_strategies.py`.
- **`test_strategy_base.py`** — read in full, then read current `models.py` in full before
  touching anything. Every field the test file's four functions exercise (`id`, `label`,
  `description`, `input_vars`, `render_fn`, `tags`, `origin`) is unchanged between old
  `strategy_base.PromptStrategy` and current `models.PromptStrategy`; the one new field
  (`priority`) has a default and nothing in the test constructs a strategy expecting its
  absence to matter. One-line import fix (`from quack_core.prompt.strategy_base import
  PromptStrategy` → `from quack_core.prompt.models import PromptStrategy`) was sufficient;
  did not force a larger rewrite where none was needed. Ran the file alone first: 4
  passed.
- **Added `test_prompt_smoke.py`** — read `quack_core/prompt/__init__.py`'s actual
  `__all__` first (`PromptService`, `PromptStrategy`, `StrategyInfo`,
  `create_default_prompt_service`, plus four `*Result` DTOs) to confirm the ruling's
  named import surface is real before writing the test, rather than assuming the ruling's
  s2 text was current. Two tests: the import itself succeeding, and
  `create_default_prompt_service()` constructing a `PromptService` instance without
  raising (it internally calls `load_pack("internal")`, read `service.py` far enough to
  confirm that path exists and is exercised).

## D. Verification — `test_prompt/` alone, then the full suite

`pytest quack-core/tests/test_prompt -q`: **6 passed**, 0 failed, 0 errors.

`pytest quack-core/tests -q --collect-only`: **1119 tests collected**, 22 file-level
collection errors (down from "cannot collect anything" pre-fix — SOW-47's own
measurement). None of the 22 are in `test_prompt/`; grepping the full run's saved output
for `test_prompt` returns zero hits anywhere in the failure/error sections — the directory
is fully inert-clean, contributing nothing but its own 6 passes.

`pytest quack-core/tests -q --continue-on-collection-errors`: **802 passed, 300 failed, 3
skipped, 14 test-level errors, 22 file-level collection errors**. Full list of the 22
collection errors is in the ledger's fourth entry — 10 in `test_cli/*` and 1 in
`test_http/test_util.py` were already named by SOW-40 (`quack_core.interfaces` and
`adapters.http.util.{new_id,stable_hash}` respectively, confirmed still the same root
causes by reading the actual `ImportError` text this run produced); the other 11 were NOT
previously named by any rev in this chain and are reported here for the first time, not
fixed — same restraint RULING-118 s4 requires (zero src-side changes) and the spawn
brief's explicit step-5 instruction not to fix what's out of scope.

## E. Push verification, the hard way

`git push -u origin repo-hygiene/prompt-registry-retire` reported success and also printed
a repo-move notice (origin `sovereignagents/quackverse.git` → canonical
`zeroemployeeorg/quackverse.git`, the same relocation SOW-40 already flagged, still
unaddressed, out of this rev's scope). Did not stop at the push's exit code. Fetched the
branch back fresh (`git fetch origin repo-hygiene/prompt-registry-retire`) and ran
`git merge-base --is-ancestor 5ea93833 origin/repo-hygiene/prompt-registry-retire`:
exit 0 (true). `git rev-parse origin/repo-hygiene/prompt-registry-retire` returns
`5ea93833fa7d7f0b3c486780d75d41b2c4ecb250`, exactly local HEAD. The push genuinely landed
on the remote, not just locally.

## F. What this rev does NOT do

- Does not merge to `quackverse` `main` — mechanically denied to a stream seat (RULING-007);
  the branch is pushed and ready for Master.
- Does not touch anything outside `quack-core/tests/test_prompt/` — `quack_core/prompt/`
  src was read-only reference, per RULING-118 s4's explicit zero-src-side-changes bound.
  Confirmed via `git diff --stat`: only the 9 files under `test_prompt/` appear.
  Confirmed no other file was touched, in either this repo or the `org` sow_repo, beyond
  this SOW filing itself.
- Does not fix any of the 22 other collection errors, the 300 test failures, or the
  ANN/E501/S104/F821 backlog SOW-47 already named as separate restaufwand — all left
  exactly as measured, not guessed at.

## Self-lint

`sow-lint`/`zeo` binaries confirmed NOT stale this session — shebangs at
`/Users/rodbot/code/zeroemployeeorg/sow-lint/.venv/bin/{sow-lint,zeo}` resolve correctly to
that venv's own `python3` symlink chain, which resolves to a real interpreter (confirmed by
running `sow-lint` and getting a real argument-parsing error, not a shebang/interpreter
failure). Self-lint run before filing; result recorded in the commit message alongside this
file. Walked the chain fresh via `zeo --locate`/`zeo --inbox` both at spawn and again
immediately before writing this file's frontmatter (post-fetch) — both reads agreed on
`n:48, supersedes:47`, no concurrent landing on this stream's chain in between. The `org`
sow_repo itself had unrelated uncommitted changes at spawn time (`STATE.md`,
`stream-index.md`, not this stream's files) — left untouched, staged only this file by
explicit pathspec.

## Channel audit

Everything in this filing — the six-vs-seven reconciliation, the file-by-file change
description, the full-suite honest measurement, and the hard-verified push — is filed
here, not left in any prior chat turn.

— repo-hygiene Claude, 2026-08-15
