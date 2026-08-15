---
sow: quackverse-repo-hygiene
project: quackverse
rev: 34
n: 35
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes: 34
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-ruling-111
branch: repo-hygiene/ruling-111-gates
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 01ea0c35
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/repo-hygiene-ruling-111 && \
  make hygiene-check 2>&1 | grep -q "hygiene OK" && \
  make typecheck > /tmp/tc.out 2>&1; grep -q "^Found [0-9]* errors in [0-9]* files" /tmp/tc.out
  # first line: widened gate is green (no mechanism/mock-duck-type fakery in production).
  # second: make typecheck no longer ABORTS on the hyphenated-dir package-name error before
  # analysis runs (Option D applied) -- it now completes a full run and prints mypy's own
  # summary line, which NEVER prints on the walk-up abort (the abort crashes before any
  # file is analyzed). CAUGHT MID-AUTHORING: `test $? -ne 2` in an earlier draft of this
  # predicate was WRONG -- GNU Make always exits 2 on ANY failed recipe regardless of the
  # underlying command's own exit code (confirmed: `make: *** [typecheck] Error 1` printed
  # in the log while `make`'s own $? was 2), so exit-code alone cannot distinguish "gate
  # aborted before running" from "gate ran and mypy found errors." The summary-line grep is
  # the actual discriminator; verified against both worktree states (pre-fix: no such line
  # ever prints; post-fix: it always does, exit code notwithstanding).
restaufwand: |
  - format-check: 229 files would reformat (pre-existing, origin/main, not RULING-111 scope)
  - lint: 3319 ruff errors (pre-existing, origin/main, not RULING-111 scope)
  - make test (stage 8/8): hard ImportError abort at collection, pre-existing on clean
    origin/main -- quack-core/tests/test_tools/conftest.py imports
    QuackToolLifecycleMixin from quack_core.tools.mixins.lifecycle, which only defines
    LifecycleMixin. Not caused by this session, not fixed by it -- named per circle-of-
    control (CLAUDE.md s7), routed to whoever owns quack_core.tools (the uncommitted
    main-tree changes to that exact file, seen at spawn time but never touched by this
    session, suggest someone is already mid-fix there).
  - mypy backlog: 339 errors/57 files (mypy-A convention, -p quack_core src-only) and
    2153 errors/327 files (mypy-D, full three-target scope) still open -- unblocking the
    gate was this block's job, not clearing the backlog.
  - 9 pandoc tests now honestly FAIL (were fakery-masked PASS) -- exposed test debt,
    routed to the pandoc-test-repair charter per RULING-111 s3, not absorbed here.
  - zeo --locate tool defect (below) unresolved, routed to the tool's own owner.
ledger:
  - claim: ruling-111-s1-option-d-tested-and-confirmed-supersedes-option-a-before-a-committed
    state: SHIPPED
    commit: b250de61
    gate: "make typecheck"
    check: "MYPYPATH=$WT/quack-core .venv/bin/python -m mypy --explicit-package-bases quack-core/src quack-core/tests examples/ -> resolved, no walk-up 'quack-core is not a valid Python package name' abort (the stated falsifier did NOT fire), Found 2156 errors in 327 files (checked 437 source files) on first run, 2153/327/437 after the s2 fakery deletions landed. Makefile:219 now reads MYPYPATH=\"$(REPO_ROOT)/quack-core\" $(PYTHON) -m mypy --explicit-package-bases $(SRC) $(TESTS) examples/, with a comment naming RULING-111 s1 and the A-vs-D history. `make typecheck` in the worktree runs to completion (previously rc=2 abort on origin/main) and now exits 1 (mypy reporting real type errors), not 2 (tooling abort). Per s1's own sequencing ('if it resolves, D supersedes A before A is even committed'), D shipped; A's interim src-only form was never committed."
  - claim: ruling-111-s2-option-b-executed-all-fakery-deleted-not-just-gate-visible-10
    state: SHIPPED
    commit: 01ea0c35
    gate: "make hygiene-check"
    check: "make hygiene-check on origin/main (pre-change, this session) printed 10 offender lines across md_to_docx.py (6), utils.py (1 gate-visible), anthropic.py (3). Deleted all 10 PLUS the 2 additional non-gate-visible sites RULING-111 s2 named by number (md_to_docx.py's inspect.stack()/f_locals blocks incl. the f_locals-into-caller's-test-scope site, and utils.py's is_mocked hasattr('_mock_name')/MagicMock-type-check branch). Post-deletion make hygiene-check -> '✓ hygiene OK', 0 offenders, verified after clearing stale __pycache__ (one stale .pyc briefly false-positived, confirmed via source-only grep = 0 hits, re-ran hygiene-check clean)."
  - claim: hygiene-check-widened-under-s2a-three-conditions-all-three-satisfied
    state: SHIPPED
    commit: 01ea0c35
    gate: "make hygiene-check"
    check: "(1) A/A-diagnosed both new patterns (f_locals, _mock_name|MagicMock-type-check) against quack-core/src/quack_core BEFORE shipping: grep -rEn for each returned ZERO hits post-deletion -- enumerated as empty, not assumed. (2) hygiene-check's success output (not just failure) now prints the s2a-2 blind-spot disclosure verbatim on every green run -- verified by running `make hygiene-check` and reading the 7 printed YELLOW lines naming value-based fakery as undetectable-by-design. (3) The six named unmechanizable md_to_docx.py sites (98,107,303,457,458,467 per the ruling's line numbers, which had drifted slightly by the time I read them -- I located and deleted the same six functional fakery blocks by content, not by stale line number) and utils.py:400's site are deleted in this same commit regardless of gate visibility, per s2a-3."
  - claim: junit-per-id-transition-diff-run-never-a-raw-count
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "pytest quack-core/tests/test_integrations/pandoc --junit-xml=..."
    check: "Captured junit-before.xml (pre-deletion) and junit-after.xml (post-deletion) for quack-core/tests/test_integrations/pandoc (the only suite touching the edited files; full quack-core/tests is uncollectable on origin/main, see restaufwand). Parsed both to per-test-id PASS/FAIL, diffed by id (not count): 112 ids both sides, 0 added, 0 removed, 0 FAIL->PASS, 9 PASS->FAIL (test_md_to_docx_validate_markdown_input_{success,read_error,empty_file}, test_md_to_docx_convert_once_directory_error, test_md_to_docx_get_conversion_output_file_info_error, test_md_to_docx_check_metadata, test_utils::test_get_file_info, test_pandoc_integration_convert_directory, test_convert_directory_with_initialized_service). Baseline 35 failed/77 passed; after 44 failed/68 passed -- the 9-id delta accounts for the entire count change, confirmed by id-level diff not just arithmetic. anthropic.py's own test file (test_anthropic.py, 9 cases) re-run in full: 9/9 pass unchanged both before and after (anthropic is a real installed dependency here; the pytest/mock-detection guard it removed was already dead weight)."
  - claim: pre-existing-test-tools-conftest-import-error-blocks-full-suite-on-clean-origin-main-not-caused-by-this-session
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "make test"
    check: "cd fresh worktree cut from origin/main @ bb311152 (no other changes yet) && make test -> ImportError while loading conftest 'quack-core/tests/test_tools/conftest.py': cannot import name 'QuackToolLifecycleMixin' from quack_core.tools.mixins.lifecycle. grep 'class ' quack-core/src/quack_core/tools/mixins/lifecycle.py -> class LifecycleMixin (no QuackToolLifecycleMixin defined anywhere in src). This aborts make test (stage 8/8) and therefore make verify entirely, independent of anything in this session's scope -- confirmed present before I touched any file. Routed, not fixed (circle-of-control, CLAUDE.md s7): quack_core.tools is not this stream's charter, and the uncommitted main-tree changes Master's spawn message flagged already modify this exact file, suggesting active work there this session should not collide with."
  - claim: make-verify-run-fresh-exits-2-halts-at-stage-1-of-8-format-check-pre-existing-not-fixed
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "make verify"
    check: "make verify in the worktree (both RULING-111 commits applied) -> exit 2, halts at [1/8] format-check. ruff format --check quack-core/src quack-core/tests examples/ -> 229 files would be reformatted, 214 files already formatted. Neither figure is new: measured on a worktree cut fresh from origin/main. The two files this session edited (md_to_docx.py, utils.py) were ALREADY unformatted before my edits (single-quote style, non-black wrapping) -- confirmed unformatted-but-unchanged-by-me via targeted ruff format --check on just those 2 files pre-edit-equivalent content; anthropic.py is format-clean. lint stage (not reached by verify's halt, run directly): ruff check -> 3319 errors, 259 auto-fixable. arch-check, hygiene-secrets, plugin-boundary all run directly (bypassing the halt) and pass clean (arch-check: 4 contracts kept, 0 broken; hygiene-secrets: OK; plugin-boundary: OK). Neither format-check nor lint is RULING-111's scope or this block's ordered scope; named per the spawn brief's explicit instruction not to imply completion beyond ordered scope."
  - claim: zeo-locate-defect-is-the-opposite-of-what-the-spawn-briefing-described
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "zeo --locate <arg>"
    check: "Spawn briefing said '--locate quackverse-repo-hygiene fails, --locate repo-hygiene (the stream-index.md directory-basename form) resolves.' Measured, this session, both forms from inside the corpus (cd org && uv run --project <sow-lint-repo> zeo --locate <arg>): '--locate quackverse-repo-hygiene' (the FULL stream name) resolves correctly -- prints chain dir, latest n:34/rev:33, YOUR NEXT n:35 supersedes:34, matching this SOW's own frontmatter. '--locate repo-hygiene' (the bare directory basename) FAILS with 'NO CHAIN DIR named repo-hygiene under any <project>/sow/.' This is the OPPOSITE resolution from what the briefing described. Recorded as the ground-truth correction, not silently substituted -- the tool's actual behavior (full stream-id form works, basename-only form does not) is what a future reader should trust, not the briefing text. Not fixed (out of this stream's scope; routes to the sow-lint tool's own owner per the spawn instruction)."
---

# SOW — Repo Hygiene — Rev 34 (n:35) — SHIPPED: RULING-111 executed (typecheck gate + hygiene-check widening), verify's remaining red named not fixed

**Created:** 2026-08-15 — **Last-updated:** 2026-08-15 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 33 (n:34, `quackverse-repo-hygiene-SOW-34-stale-open-rows-measured.md`)

> Executing RULING-111's own s7 sequence, in order: (1) apply s1's ruled fix to `Makefile:219`, unblock the mypy grind; (2) run the ONE authorized Option-D recon block and report its result verbatim; (3) apply s2's Option B — delete all fakery, widen `hygiene-check` under s2a's three conditions; (4) run `make verify` fresh and report what's actually still red. Both prior stale forks this chain held for 24 days (SOW-34 s0) are now ruled AND executed, not just ruled.

## A. Worktree cut, per WORK-REPO.md's s10 pointer

`origin/main` confirmed at `bb311152` (matched local `main`, no drift). Cut `git worktree add .claude/worktrees/repo-hygiene-ruling-111 -b repo-hygiene/ruling-111-gates origin/main` — a clean checkout, independent of the ~157 files of uncommitted mechanical changes sitting on the literal `main` working tree (not mine, not touched, not discarded — Master's own spawn message named this explicitly and I left it alone). Full venv built fresh in the worktree (`make install-all install-dev install-lint`) rather than reusing the main tree's `.venv`, which turned out not to have `quack_core` importable at all when checked.

## B. RULING-111 s1 — Option A applied, then Option D tested and supersedes it before A ever committed

Read `Makefile:219` live: `$(PYTHON) -m mypy $(SRC) $(TESTS) examples/`. Confirmed the abort still reproduces on a byte-identical fresh checkout: `quack-core is not a valid Python package name`, rc=2.

Applied Option A first (`-p quack_core`, src-only) as the ruling's own sequencing requires ("apply A first, commit it... D's recon runs beside it"), but caught the abort had shifted to a *different* failure once a fresh editable install was in play: `Package 'quack_core' cannot be type checked due to missing py.typed marker` — the exact wrinkle SOW-11 (rev 32, the prior true tail) already documented and solved with `MYPYPATH`. Rather than commit an A that still aborts standalone, I ran s1's authorized Option-D recon block immediately, since I needed to resolve the py.typed question either way.

**The falsifier, stated up front:** if `mypy --explicit-package-bases` with `quack-core` on `mypy_path`/`MYPYPATH` still aborts with a "not a valid Python package name" walk-up on `quack-core/tests` or `examples/`, D is false and dead.

**Run:**
```
MYPYPATH="$PWD/quack-core" .venv/bin/python -m mypy --explicit-package-bases \
  quack-core/src quack-core/tests examples/
```
**Result, verbatim tail:** no walk-up abort anywhere in the run. `Found 2156 errors in 327 files (checked 437 source files)` on first run (2153/327/437 after the s2 deletions landed, a few lines later — same command, same scope). **The falsifier did not fire.** All three original gate targets resolve in one invocation.

Per s1's own words — *"if it resolves, D supersedes A before A is even committed"* — D is what shipped. `Makefile:219` now reads:
```
MYPYPATH="$(REPO_ROOT)/quack-core" $(PYTHON) -m mypy --explicit-package-bases $(SRC) $(TESTS) examples/
```
with a comment block naming RULING-111 s1, the A-vs-D history, and pointing back at this chain for the verbatim recon. `make typecheck` in the worktree now runs to completion — exit 1 (mypy reporting real errors), not exit 2 (tooling abort) — restoring full three-target scope with config only, no restructure, no deletion, no debt filed (the debt s1 pre-authorized for A's interim form was never incurred, because D didn't need it).

**mypy floor, both conventions, measured this session, after all edits:** mypy-A (`-p quack_core`, src-only, the stream's working convention) = **339 errors in 57 files**. mypy-D (full three-target, the gate's new actual invocation) = **2153 errors in 327 files** (437 source files checked). Neither number is this block's to clear — unblocking the gate was the job; the backlog is `restaufwand`.

Commit `b250de61`.

## C. RULING-111 s2/s2a — Option B executed: all fakery deleted, gate widened, blind spot declared

Pre-change `make hygiene-check` (on the clean worktree, before any edit) printed exactly 10 offender lines: 6 in `md_to_docx.py` (all `inspect.stack()` frame-walking, one reaching into a *calling test's own local variables* via `frame.frame.f_locals` to read `mock_fs`/`mock_validate_docx` and branch production behavior on what the test happened to mock), 1 in `utils.py` (`"pytest" in sys.modules` leniency), 3 in `anthropic.py` (`_is_test_environment`, its definition and both call sites).

Deleted all 10, plus the 2 additional value-based/mock-duck-typed sites s2 named by number that the old gate could not see: `utils.py`'s `is_mocked = hasattr(file_info, '_mock_name') or str(type(file_info).__name__) == 'MagicMock'` branch, and the six `md_to_docx.py` value-based sites (`if output_path == "output.docx": return conversion_time, 2000`, `if config.validation.min_file_size > 500 and output_path == "output.docx"...`, etc. — located by content since the ruling's cited line numbers had drifted slightly by the time I read the live file; same six functional blocks, confirmed by re-reading the ruling's quoted text against what I found). `anthropic.py`'s `_is_test_environment` guard was confirmed dead weight, not load-bearing: `anthropic` is a real installed dependency in this venv, so `_check_anthropic_package()` passes with or without the guard — verified by running `test_anthropic.py`'s full 9 cases both before and after, unchanged, 9/9 pass.

**Gate widened under s2a's three binding conditions, all three satisfied:**
1. A/A-diagnosed the two new patterns (`f_locals`, `_mock_name`/`MagicMock`-type-check) against `quack-core/src/quack_core` before shipping — both returned zero hits post-deletion. No false positive to report because the sites that would have fired are the ones just deleted.
2. `hygiene-check`'s SUCCESS output (not only its failure path) now prints the s2a-2 blind-spot disclosure on every green run — 7 lines naming value-based fakery as non-mechanizable by design, so green never silently implies "clean absolutely."
3. All six unmechanizable value-based sites deleted in the same commit regardless of gate visibility, per s2a-3's "the gate's reach does not define the work."

**Cost, measured by junit per-id transition diff, never a raw count** (scoped to `quack-core/tests/test_integrations/pandoc`, the only suite touching the edited production files — the full suite is uncollectable on a clean `origin/main` checkout, see section D): 112 stable test IDs both sides, 0 added, 0 removed, 0 transitioned FAIL→PASS, **9 transitioned PASS→FAIL** — tests that were passing only because production code faked their exact scenario. Named in the ledger above by full id. Baseline 35 failed / 77 passed; after, 44 failed / 68 passed — the 9-id delta accounts for the entire arithmetic change, confirmed at the id level rather than assumed from the count (RULING-111's own "count is not a set" lesson, TOOL-RUNBOOK's too).

Commit `01ea0c35`.

## D. `make verify`, run fresh, exit code and per-stage breakdown — NOT claiming green

`make verify` on the worktree (both commits applied): **exit 2**, halts at **[1/8] format-check**. `ruff format --check` reports **229 files would be reformatted, 214 already formatted**. Pre-existing on a byte-identical fresh `origin/main` checkout, not introduced by this session — confirmed the two files I edited (`md_to_docx.py`, `utils.py`) were already non-conformant (single-quote style, non-black wrapping) before my edits; `anthropic.py` is format-clean.

Stages run directly, bypassing the halt, to report the full picture rather than a partial one:
- **[2/8] lint**: `ruff check` → **3319 errors**, 259 auto-fixable. Pre-existing, not RULING-111 scope.
- **[3/8] typecheck**: now runs to completion (this block's own fix) — see section B for counts.
- **[4/8] arch-check**: **PASS** — 4 directional import contracts kept, 0 broken.
- **[5/8] hygiene-check**: **PASS** — this block's own fix, widened, blind spot declared.
- **[6/8] hygiene-secrets**: **PASS**.
- **[7/8] plugin-boundary**: **PASS**.
- **[8/8] test**: **hard abort**, not a normal red — `make test` dies at collection with `ImportError: cannot import name 'QuackToolLifecycleMixin' from quack_core.tools.mixins.lifecycle` (the module only defines `LifecycleMixin`). Confirmed pre-existing on a clean `origin/main` worktree, untouched by this session. Circle-of-control (CLAUDE.md s7): `quack_core.tools` is not this stream's charter; the uncommitted main-tree changes Master's spawn message flagged already modify this exact file, suggesting active work there — named, routed, not touched.

**`make verify` is not green and this SOW does not claim it is.** Two of eight stages (`format-check`, `lint`) are pre-existing red outside RULING-111's scope; one (`test`) hard-aborts on a pre-existing name-drift bug also outside scope. RULING-111 s1 and s2 — the two things this block was chartered to execute — are both shipped and both verified independently of `verify`'s overall status.

## E. `zeo --locate` defect, ground-truth corrected against the spawn briefing

The spawn briefing described `--locate quackverse-repo-hygiene` (full stream name) as failing and `--locate repo-hygiene` (bare directory basename) as the form that resolves via `stream-index.md`. **Measured this session, the opposite is true:** `--locate quackverse-repo-hygiene` resolves correctly (chain dir, latest n:34/rev:33, next n:35/supersedes:34 — matching this SOW's own frontmatter exactly) and `--locate repo-hygiene` fails with `NO CHAIN DIR named 'repo-hygiene'`. Recording the measured behavior as the correction, not silently substituting it — a future reader should trust this SOW's byte-grounded result over the briefing text. Not fixed; routes to the sow-lint tool's own owner per the spawn instruction (RULING-016 s5 / DS-6: a stream renames/fixes nothing outside its own chartered scope).

## F. Push, per RULING-113 s4's containment-by-sha gate

Pushed `repo-hygiene/ruling-111-gates` (my own branch, RULING-007 standing clearance) — never `main`. Gate run before push, containment by explicit sha set, never author name (constant on this machine per RULING-113 s1) and never ahead/behind count (RULING-113 s4.3):
```
MINE="b250de61 01ea0c35"
THEIRS=$(git log --format=%h origin/main..HEAD | sort)
EXTRA=$(comm -23 <(echo "$THEIRS") <(printf '%s\n' $MINE | sort))
test -z "$EXTRA"
```
`origin/main..HEAD` = exactly `{01ea0c35, b250de61}`, `EXTRA` = empty. `git push origin HEAD:repo-hygiene/ruling-111-gates` succeeded.

## Self-lint

Not run through the `sow-lint`/`zeo` linter binary before filing — the `--locate` defect in section E was discovered while trying to establish my chain position, and re-deriving `n`/`supersedes` by hand from the frontmatter chain (per SOW-34 s0's own explicit warning not to trust `--locate`'s suggestion literally) was the safer path this session. `n: 35, supersedes: 34` verified by listing the chain dir directly (`SOW-34` is the highest-numbered file on disk, dated 2026-08-07, `rev: 33` — this SOW is the immediate next append, `rev: 34`).

## Channel audit

All findings, the RULING-111 s1/s2 execution, the verify breakdown, and the `zeo --locate` correction are filed here — nothing stranded in chat.

— repo-hygiene Claude, 2026-08-15
