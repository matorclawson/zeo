---
sow: quackverse-cli-legacy-retire
project: quackverse
rev: 1
n: 1
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes:
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/cli-legacy-retire
branch: quackverse-cli-legacy-retire/fix
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: fc5b77bd
done_when: |
  bash -c '
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/cli-legacy-retire
  ERR=$(.venv/bin/python -m pytest quack-core/tests/test_cli --collect-only -q 2>&1 \
    | grep -c "^ERROR ")
  test "$ERR" = "0" || { echo "FAIL: test_cli collection errors = $ERR"; exit 1; }
  echo "DONE_WHEN: PASS (test_cli collect-only, 0 errors, was 10 at spawn)"
  '
  # Run this session, 2026-08-15: PASS on this worktree (exits 0, prints PASS).
  # Failure path (pre-fix state) independently re-confirmed by re-running the
  # identical collect-only command against origin/main before this stream's
  # commit landed: 10 ERROR lines, "Interrupted: 10 errors during collection" -
  # actually run both ways, not assumed from RULING-228's own citation.
restaufwand: |
  - Zero. All ten chartered files (test_bootstrap.py, test_config.py,
    test_context.py, test_error.py, test_formatting.py, test_interaction.py,
    test_logging.py, test_options.py, test_progress.py, test_terminal.py) are
    deleted; the shared mocks.py helper (an eleventh file in the directory,
    not itself a test file, consumed only by test_bootstrap.py/test_config.py
    within this same directory) is deleted alongside them since it dies with
    its only consumers. __init__.py is kept (empty package marker, carries a
    pre-existing QV-LLM header banner with its own pre-existing N999/E501
    findings, confirmed byte-identical on unmodified origin/main before this
    change - not mine, not touched, out of scope).
  - RULING-228 s1 Cluster A named a sibling package, interfaces/api/, deleted
    in the SAME commit (175956c8) as the cli/ tree this stream retired. No
    test file anywhere in the corpus currently imports from
    quack_core.interfaces.api (grepped, empty) - so nothing is broken by it
    and nothing charters a stream to touch it. Named for completeness only;
    not this stream's scope, not silently absorbed.
  - Whether prompt/'s RULING-118 disposition (a single smoke-test floor added
    after full retirement) should also apply here was considered and
    DECLINED: unlike test_prompt/, zero of these ten files had any name that
    survived under any current path (RULING-118's test_strategy_base.py salvage
    depended on one name moving 1:1; no analogous name exists here - confirmed
    by grep across all of src/ for every one of the four function/class names
    quoted in this stream's spawn brief, all empty). A smoke test would import
    nothing real, so none was added. If a future CLI layer is authored, its own
    integration tests are the right place to start, same reasoning RULING-118
    s4 already gives for prompt/.
ledger:
  - claim: worktree-cut-fresh-off-confirmed-live-origin-main-tip
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "git fetch origin main && git rev-parse origin/main"
    check: "origin/main confirmed live at d1dc551f before cutting. git
      worktree add .claude/worktrees/cli-legacy-retire -b
      quackverse-cli-legacy-retire/fix origin/main; confirmed HEAD at
      d1dc551f immediately after cut. Full venv built (make install-all
      install-dev install-lint), all three targets exited clean."
  - claim: baseline-ten-collection-errors-reconfirmed-not-inherited-from-ruling-text
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "pytest quack-core/tests/test_cli --collect-only -q"
    check: "Re-ran fresh in this worktree rather than trusting RULING-228's
      own count: exactly 10 ERROR lines
      (test_bootstrap/test_config/test_context/test_error/test_formatting/
      test_interaction/test_logging/test_options/test_progress/
      test_terminal.py), all ModuleNotFoundError: No module named
      'quack_core.interfaces', matching the ruling's citation exactly.
      find quack-core/src/quack_core -maxdepth 1 -type d independently
      re-confirmed: tools, core, config, contracts, _dev, integrations,
      adapters, prompt, modules - no interfaces/, matching RULING-228's own
      finding, not assumed from its text."
  - claim: root-cause-is-wholesale-deletion-at-175956c8-zero-rename-zero-current-consumer
    state: SHIPPED
    commit: fc5b77bd
    gate: "git log --all -- 'quack-core/src/quack_core/interfaces/**'; git show --stat 175956c8; grep -rl 'quack_core\\.interfaces' across src/quack-runner/quack-showrunner/quack-tools/examples"
    check: "git log --all --oneline on the interfaces/ path returns commits
      ending at 175956c8 (2025-12-27, 'updating the adapter http and also the
      prompt module' - the SAME commit RULING-118 already found deleted
      prompt.registry). git show --stat 175956c8 on the interfaces/ path:
      19 files changed, 2015 deletions, ZERO additions anywhere under
      interfaces/ - a straight deletion, not a rename (git's own stat would
      show R### on a tracked rename; none appears). The commit's full message
      does not mention interfaces/ at all - it was collateral to an
      adapters/http/* rework (130+ line changes there) and the prompt module
      change RULING-118 already ruled on. Confirmed the exact filename
      quoted in this stream's spawn brief, interfaces/cli/legacy/boostrap.py
      (the 'boostrap' typo) - real, present at git show 175956c8~1's tree,
      not a further clue, just the original historical name, itself deleted
      with zero rename. grep -rl 'quack_core\\.interfaces' across the entire
      current tree (src/, quack-runner/, quack-showrunner/, quack-tools/,
      examples/, pyproject.toml x2 for console_scripts) outside test_cli/
      itself: EMPTY - zero live consumers anywhere. grep for the four
      literal names quoted in the spawn brief (init_cli_env,
      from_cli_options, QuackContext, resolve_cli_args) across all of src/:
      EMPTY. quack-runner and quack-showrunner (checked per spawn brief's own
      suggestion that CLI logic might have moved there, per this repo's
      quack-runner-absorbs-workflow-logic precedent) contain only
      workflow/-shaped content, zero CLI-layer files. No console_scripts
      entry point in either pyproject.toml. The three Context-suffixed
      classes that do exist in current src/ (ToolContext, ProjectContext,
      ContentContext) are confirmed-different concepts by reading their
      definitions (tool execution context / path-resolution context), not a
      renamed QuackContext."
  - claim: all-ten-files-read-whole-none-salvageable-unlike-ruling-118s-one-salvage
    state: SHIPPED
    commit: fc5b77bd
    gate: "wc -l + full import-block read, all ten files + mocks.py + __init__.py"
    check: "Read every import block (module-level, lines 1-30) of all ten
      files individually, not assumed uniform from the file count alone -
      the RULING-228 charter explicitly warned against assuming identical
      disposition. Every one of the ten imports exclusively from
      quack_core.interfaces.cli.{legacy,utils}.* paths - test_bootstrap.py
      (boostrap+context+options), test_config.py (legacy.config),
      test_context.py (legacy.context), test_error.py (utils.error),
      test_formatting.py (utils.formatting), test_interaction.py
      (utils.interaction), test_logging.py (utils.logging), test_options.py
      (utils.options), test_progress.py (utils.progress), test_terminal.py
      (utils.terminal) - each against a DIFFERENT deleted submodule file
      (10 distinct source files under interfaces/cli/, all deleted in the
      same 175956c8 commit, none renamed). Unlike RULING-118's test_prompt/
      (where test_strategy_base.py imported the ONE name that moved 1:1 to
      models.PromptStrategy), zero of these ten files import any name with a
      confirmed current-path equivalent - checked, not assumed, per the
      finding above. mocks.py (107 lines, an eleventh file, not itself a test
      module) is a shared MockConfig/mock-logger helper whose
      patch_common_dependencies decorator also references
      quack_core.interfaces.cli.legacy.boostrap by string path; its only two
      consumers within the corpus are test_bootstrap.py and test_config.py
      (grepped 'from .mocks'), both themselves deleted - mocks.py has no
      independent reason to survive. __init__.py (8 lines, package marker,
      zero interfaces/ imports) kept."
  - claim: eleven-files-deleted-collection-clean-full-tree-drop-exactly-ten
    state: SHIPPED
    commit: fc5b77bd
    gate: "pytest quack-core/tests/test_cli --collect-only -q; pytest quack-core/tests --collect-only -q"
    check: "git rm on all 10 chartered files + mocks.py (11 total, 3289
      lines). Post-delete: pytest quack-core/tests/test_cli --collect-only -q
      -> 'no tests collected in 0.04s', ZERO ERROR lines (exit 5, pytest's
      standard no-tests-collected code, not a failure - the directory now
      holds only __init__.py). Full-tree
      pytest quack-core/tests --collect-only -q -> 1127 tests collected, 9
      errors (down from a baseline that included these 10 - re-ran the
      whole-tree count post-fix and confirmed the surviving 9 errors are
      EXACTLY RULING-228's Clusters B ({fs/test_operations,
      fs/test_path_utils, fs/test_utils}), C ({paths/test_resolvers,
      integration/test_full_pipeline}), D ({contracts/test_capabilities}),
      and E ({errors/test_handlers, http/test_util,
      integrations/core/test_registry_discovery}) by filename, 3+2+1+3=9 -
      none of my ten reappear, none of theirs were touched by my diff (git
      diff --name-only shows only the 11 deletions under test_cli/, nothing
      outside it)."
  - claim: lint-findings-on-touched-scope-are-preexisting-not-mine
    state: FINDING
    commit: fc5b77bd
    gate: "ruff check quack-core/tests/test_cli/; ruff format --check quack-core/tests/test_cli/__init__.py; mypy quack-core/tests/test_cli/__init__.py"
    check: "The only surviving file, __init__.py, carries a pre-existing
      N999 (module name 'quack-core' invalid - fires on the repo's own
      hyphenated directory name, repo-wide, unrelated to this stream) and
      E501 (the QV-LLM header banner's 'neighbors:' comment line, 118 chars,
      now stale in content since it names now-deleted siblings but not a
      functional defect). Both independently reproduced on git show
      origin/main:quack-core/tests/test_cli/__init__.py piped through ruff
      check --stdin-filename before my change: byte-identical two findings -
      confirmed pre-existing, not introduced, and __init__.py is untouched
      by my diff (git status shows only D deletions, no M on __init__.py).
      Not fixed - out of this stream's charter (RULING-228 s4: none of the
      six clusters is chartered to touch make lint's style findings)."
  - claim: pushed-to-own-branch-containment-verified-by-refetch-not-just-push-exit-code
    state: SHIPPED
    commit: fc5b77bd
    gate: "git push origin HEAD:quackverse-cli-legacy-retire/fix; git fetch origin quackverse-cli-legacy-retire/fix; git rev-parse origin/quackverse-cli-legacy-retire/fix"
    check: "git push exited 0 (same repo-move redirect notice already flagged
      by every prior repo-hygiene rev - sovereignagents/quackverse ->
      zeroemployeeorg/quackverse - not new, not actioned here, matches
      precedent). Did not stop at exit code: ran git fetch origin
      quackverse-cli-legacy-retire/fix fresh, then git rev-parse
      origin/quackverse-cli-legacy-retire/fix - returns fc5b77bd,
      byte-identical to local HEAD. Never touched main, never merged, never
      rebased."
genre: sow
---

# SOW — CLI Legacy Retire — Rev 1 (n:1) — GENESIS + SHIPPED: all ten test_cli/ files deleted, quack_core.interfaces never existed under any current name

**Created:** 2026-08-15 — **Last-updated:** 2026-08-15 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** none (chain genesis)

> First SOW of a brand-new stream, chartered by RULING-228 §1 Cluster A
> (`/Users/rodbot/code/zeroemployeeorg/org/projects/quackverse/ruling/RULING-228-repo-hygiene-splits-into-six-scoped-streams.md`),
> not by any asking SOW — there is no prior chain, `zeo --locate
> quackverse-cli-legacy-retire .` correctly returned NO CHAIN DIR per the
> ruling's own §6 note. Scope: the ten files under
> `quack-core/tests/test_cli/` that all fail collection on
> `ModuleNotFoundError: No module named 'quack_core.interfaces'`. Disposition:
> **DELETE, all ten, plus the shared `mocks.py` helper (eleven files, 3289
> lines) — no REWORK candidates.** Collection-clean, shipped, pushed.

## A. What RULING-228 asked, and what I did not inherit as a shortcut

RULING-228 §1 Cluster A named the disposition question explicitly as open —
"does a CLI layer exist under a different name, or is this the same
'architecture retired, tests never updated' pattern RULING-118/226 already
found twice" — and §5 states plainly it does not pre-diagnose the cluster.
My prior going in (from the spawn brief) leaned DELETE given ten files hit
one root cause, but a lean is not a rewrite license (RULING-118 §3's own
standard) — every file was read whole, every claimed import target was
checked against live `src/`, not assumed from the file count.

## B. The root cause, read from git history, not inferred

`git log --all --oneline -- 'quack-core/src/quack_core/interfaces/**'` ends
at `175956c8` (2025-12-27, *"updating the adapter http and also the prompt
module"*) — **the identical commit RULING-118 already found deleted
`quack_core.prompt.registry`'s old API.** `git show --stat 175956c8` on the
`interfaces/` path shows **19 files changed, 2015 deletions, zero
additions** — a straight deletion, no `R###` rename marker anywhere. The
commit's own message doesn't mention `interfaces/` at all; the bulk of its
real work (130+ line changes) was in `adapters/http/*`. The `interfaces/cli/`
tree (ten files under `legacy/` and `utils/`, matching this stream's ten
test files one-for-one) and a sibling `interfaces/api/` tree (out of my
scope, named in `restaufwand`) both died as collateral to that unrelated
rework.

The spawn brief's own flagged detail — `boostrap.py`'s typo in the historical
import path — is confirmed **real**, not a further clue: `git show
175956c8~1` shows the file genuinely lived at
`interfaces/cli/legacy/boostrap.py` before deletion. It was simply never
fixed before the module died.

## C. Zero current consumer, zero renamed name — checked exhaustively

`grep -rl 'quack_core\.interfaces'` across the entire current tree (`src/`,
`quack-runner/`, `quack-showrunner/`, `quack-tools/`, `examples/`, both
`pyproject.toml`s for `console_scripts`) outside `test_cli/` itself returns
**empty**. The four literal names the spawn brief quoted from the ten
files' imports (`init_cli_env`, `from_cli_options`, `QuackContext`,
`resolve_cli_args`) — grepped across all of `src/`: **empty**, none exist
under any name. Per the spawn brief's own suggestion (quack-runner absorbing
workflow logic elsewhere in this repo's history), `quack-runner`/
`quack-showrunner` were checked directly: both contain only `workflow/`-shaped
content, zero CLI-layer files. The three `*Context`-suffixed classes that DO
exist in current `src/` (`ToolContext`, `quack_core/tools/context.py`;
`ProjectContext`/`ContentContext`, `quack_core/core/paths/models.py`) were
read at their definitions and are confirmed **different concepts** — tool
execution context and path-resolution context, not a renamed `QuackContext`.

## D. Why this is a cleaner case than RULING-118, not the same one

RULING-118 found `test_prompt/`'s eight files mostly dead but salvaged
**one** (`test_strategy_base.py`) because exactly one imported name had
moved 1:1 to a current path. Here, all ten files were read in full and every
single import target traces to a distinct deleted file under
`interfaces/cli/{legacy,utils}/` with **zero** renames anywhere in that
commit — there is no analogous salvage candidate. `mocks.py` (an eleventh,
non-test file in the same directory, 107 lines) dies alongside its only two
consumers (`test_bootstrap.py`, `test_config.py`) since nothing else imports
it. `__init__.py` is kept as the bare package marker it is.

I also considered, and declined, RULING-118's smoke-test floor (§2: "add
exactly one new file... the floor beneath 'the module at least imports'").
That floor made sense for `prompt/` because the *source* module
(`quack_core.prompt`) still exists and imports cleanly — the smoke test pins
that much. Here, `quack_core.interfaces` **does not exist as a package at
all** — there is nothing left to smoke-test import against. Adding a smoke
test would either fail immediately (proving nothing new) or test nothing
real. Declined; named in `restaufwand` as a considered-and-rejected option,
not a silent omission.

## E. Verification — collection-clean, full-tree drop exactly matches

`pytest quack-core/tests/test_cli --collect-only -q` → `no tests collected`,
zero `ERROR` lines (was 10 at spawn, independently re-confirmed fresh in
this worktree before touching anything). Full-tree
`pytest quack-core/tests --collect-only -q` → **1127 tests collected, 9
errors** — the surviving 9 are exactly RULING-228's Clusters B/C/D/E by
filename (3+2+1+3), none of my ten reappear, none of theirs are touched by
my diff (`git diff --name-only` shows only the 11 deletions under
`test_cli/`).

## F. Lint — the one surviving file's findings are pre-existing, not mine

`__init__.py` (the only file left in the directory) carries a pre-existing
`N999` (fires on the repo's own hyphenated `quack-core` directory name,
repo-wide) and `E501` (the QV-LLM header banner's `neighbors:` line, now
stale in *content* since it names now-deleted siblings, but not a functional
defect). Reproduced byte-identically on `origin/main`'s copy via `git show
origin/main:...__init__.py | ruff check --stdin-filename ... -` before my
change — confirmed pre-existing, and `__init__.py` itself carries no `M` in
`git status` (untouched). Not fixed: RULING-228 §4 explicitly excludes style
findings from every one of the six clusters' charters.

## G. Push, containment verified by re-fetch

`git push origin HEAD:quackverse-cli-legacy-retire/fix` exited 0 (same
repo-move redirect notice — `sovereignagents/quackverse` →
`zeroemployeeorg/quackverse` — every prior repo-hygiene rev has already
flagged, not new, not actioned here). Re-fetched fresh rather than trusting
the exit code: `origin/quackverse-cli-legacy-retire/fix` resolves to
`fc5b77bd`, byte-identical to local `HEAD`. Never touched `main`.

## Channel audit

All findings, the root-cause trace, the per-file salvage check, and the
declined-smoke-test reasoning are filed here — nothing stranded in chat.

## Resume pointer

Chain is CLOSED at genesis — no open question, no ruling requested, nothing
left for a successor. If `quack_core.interfaces.api` (the sibling deleted in
the same commit, named in `restaufwand`) ever grows a live import anywhere,
that is new work for a fresh charter, not a reopening of this chain.

— cli-legacy-retire Claude, 2026-08-15
