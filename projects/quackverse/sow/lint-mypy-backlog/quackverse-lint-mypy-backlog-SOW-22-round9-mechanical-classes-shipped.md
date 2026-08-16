---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 18
n: 22
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 21
status: SHIPPED
resolved_by: "ruling: RULING-232 (N999 disposition)"
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Master spawn, round 9: operator directive to drive make lint from 875 to 0 and
  make test from 135 failures to 0 on main. Six parallel streams on disjoint scopes; this
  stream's charter is five small mechanical rule classes repo-wide: N999 (95, RULING-232),
  the 2 invalid-syntax f-string errors, A002 (spawn said 14, live re-measure found 12), S110
  (4), E402 (7, all in examples/http_adapter_usage.py)."
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round9-mechanical
branch: quackverse-lint-mypy-backlog/round9-mechanical
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 68770c2e
done_when: |
  cd /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/worktrees/lint-mypy-round9-mechanical && \
  .venv/bin/python -m ruff check quack-core/src quack-core/tests examples \
    --select N999,A002,S110,E402 2>&1 | grep -qx "All checks passed!" && \
  .venv/bin/python -m ruff check quack-core/src quack-core/tests examples 2>&1 | grep -q "Found 755 errors" && \
  git log --oneline -1 | grep -q 68770c2e && \
  git log --format=%h origin/main..HEAD | grep -qx 68770c2e && \
  echo "DONE_WHEN: PASS (N999/invalid-syntax/A002/S110/E402 all at 0; whole-repo lint at
    755, down from 875; commit landed and pushed to own branch)"
  # Run this session, 2026-08-16: PASS.
restaufwand: |
  WHAT SHIPPED, five commits on quackverse-lint-mypy-backlog/round9-mechanical, base
  origin/main @df4f9278:

  1. N999 (95 to 0, commit 7e456674): RULING-232's disposition applied verbatim. Live
  fire-proof confirmed all 95 hits fire on exactly `quack-core/**/__init__.py` (grep for
  non-__init__.py N999 hits returned empty before touching anything), so the tight glob from
  the ruling's imperative was used, not the wider one. Added ONE per-file-ignores entry to
  root pyproject.toml with a reason comment citing RULING-232 and naming repo-restructure as
  unspawned debt, same shape as the two existing S101 entries. (file,rule) set-diff: exactly
  95 pairs removed, all N999, zero pairs added -- no other rule perturbed. Did NOT rename
  quack-core/ or touch any import path or package declaration.

  2. invalid-syntax f-string (2 to 0, commit 2ee0ea01): quack_core/prompt/strategies/core.py
  line 497 used `f"...{('\n\n'.join(examples))}\n"` -- a backslash literal inside an f-string
  replacement field, syntax requiring Python 3.12+ while pyproject.toml targets 3.10-3.13.
  Fixed by computing `joined_examples = "\n\n".join(examples)` as a separate statement before
  the f-string, then interpolating the plain variable. VERIFIED BEHAVIORALLY, not just by
  reasoning: python3.13 is installed on this machine and DOES support the old syntax, so I ran
  the ACTUAL original buggy expression as a standalone function against 6 representative
  inputs (None, "", [], a two-item list, a plain string, a one-item list) and diffed
  byte-for-byte against the new transformation -- all 6 matched exactly. This is a true A/B
  execution, not inference. (Also separately confirmed via direct import + call of the fixed
  render_react_prompting that the no-examples and list-examples paths produce the expected
  output; the existing test_prompt/ smoke suite -- which only asserts the package's public
  import surface per RULING-118 s2, no behavioral test existed for this function specifically
  -- still passes, 6/6.)

  3. A002 (12 to 0, commit 7021cf66; spawn said "14 hits" -- live re-measure this session
  found 12, both via --statistics and via full listing, confirmed twice; the spawn's figure
  had drifted, as it warned it might): builtin-shadowing function params renamed across 8
  files. registry.py:73 (`callable`) is production code -- OperationRegistry.register's
  `callable` param renamed to `callable_`; grepped ALL callers of `.register(` repo-wide
  first and found 4 call sites in quack-core/tests/test_adapters/test_http_adapter.py using
  `callable=` as an explicit keyword arg (the other ~70 `.register(` call sites found by grep
  were a DIFFERENT class's `.register()` -- PluginRegistry/IntegrationRegistry, single
  positional arg, unrelated), so all 4 were updated to `callable_=` in the same commit --
  purely mechanical, no assertion touched. quack-core/tests/test_http/test_jobs.py also calls
  `.register()` on the same OperationRegistry but via a DIFFERENT (already-broken)
  `Operation(name=..., fn=..., is_async=...)` construction that doesn't match this dataclass's
  real fields at all (`fn`/`is_async` don't exist on it) -- confirmed via disposable-worktree
  A/B this was ALREADY failing with TypeError on origin/main before I touched anything, out of
  my scope (test_http/ test-failure fixes belong to another stream), and doesn't use
  `callable=` so my rename doesn't affect it either way.

  Remaining 11 sites, all test mock/fixture files, each call-site-checked before renaming:
  tests/test_integrations/llms/mocks/anthropic.py (id-.4x: MockAnthropicResponse id/type,
  MockAnthropicStreamingResponse id, MockAnthropicErrorResponse type) and mocks/openai.py
  (MockOpenAIResponse id, MockOpenAIErrorResponse type) -- grepped every call site of each
  mock class repo-wide; `id=` is NEVER used as a keyword against any of these four classes
  anywhere (only content=/model= keywords observed), safe rename with zero external call-site
  changes. `type=` IS used as a keyword against MockAnthropicErrorResponse at exactly 6 call
  sites in tests/test_integrations/llms/clients/test_anthropic.py (all updated to `type_=` in
  the same commit) but never against MockOpenAIErrorResponse or MockAnthropicResponse anywhere
  (confirmed by grepping `type=` across the whole llms tests tree and reading every hit).
  tests/test_integrations/pandoc/conftest.py: a nested `DataResult.format` param renamed to
  `fmt`, one internal call site (same file) updated. tests/test_integrations/pandoc/
  test_pandoc_integration_edge_cases.py and test_pandoc_utils.py: `mock_import(name, globals,
  locals, fromlist, level)` -- a side_effect replacement for `builtins.__import__` -- renamed
  globals/locals to globals_/locals_; Python's import protocol invokes `__import__`
  positionally, never by keyword, so this is safe with zero external callers, confirmed by
  reading how `mock_import` itself is wired (`patch("builtins.__import__",
  side_effect=mock_import)`) and how it forwards to `original_import` (also positional).

  VERIFICATION METHOD (recurring hazard, disclosed): first attempt to verify pre-existing test
  failures used `git stash` to snapshot the pre-edit tree -- caught myself immediately (WORK-
  REPO.md, which THIS chain wrote in the immediately-prior commit df4f9278, explicitly warns
  git stash is unsafe across concurrent worktrees sharing one .git dir, refs/stash is shared)
  and popped it back within the same tool call before any other operation touched the shared
  ref; `git stash list` before popping showed exactly one entry matching my own message, no
  collision this time, but the near-miss confirms the doctrine note is correctly targeted at a
  real, easy-to-repeat mistake. Switched immediately to the safe method already proven this
  session: `git worktree add <scratch-path> <known-good-sha>`, build a throwaway venv there,
  run the exact same test file, diff failure names, `git worktree remove --force` when done.
  Used this method twice (once for the registry.py rename, once for the pandoc A002 renames)
  -- both times confirmed byte-identical failure sets between the disposable pre-edit
  worktree and the pre-edit HEAD state, i.e. zero regressions from any A002 rename.

  4. S110 (4 to 0, commit dee6de43): four bare try/except/pass sites judged individually, not
  blanket-suppressed. core/paths/models.py:24 and integrations/llms/service/dependencies.py:41
  and tests/conftest.py:77 kept as silent swallows with a `# noqa: S110` plus an expanded
  reasoned comment (respectively: pure string ops essentially never raise and None is a safe
  fallback; an optional local Ollama server not running is the expected common case, not an
  error; a monkeypatched Path.__init__ that runs on every Path() construction in the whole
  test suite, where a failed __fspath__() should silently fall through to the original
  __init__'s own error path rather than log on every call). integrations/pandoc/operations/
  html_to_md.py:433 was judgment-called the other way: this except wraps a best-effort re-read
  of the output file to refine a size estimate, sits right next to a sibling try/except in the
  same function that already logs a warning on a size-conversion failure, and a silent swallow
  here could hide a real problem (permissions, encoding) rather than an expected-absent
  condition -- upgraded to `logger.debug(...)` with the exception message, matching the file's
  own established logging pattern rather than adding another blanket suppression.

  5. E402 (7 to 0, commit 68770c2e): all 7 hits in examples/http_adapter_usage.py, confirmed
  via --statistics this is the ONLY file in examples/ firing E402. Read the full 324-line
  file: it is not disorganized -- it bundles THREE separate illustrative scripts (an HTTP
  adapter demo, a sample_config.yaml block embedded as a docstring, a client_example.py block,
  a webhook_server.py block) under `# File: examples/<name>` marker comments, confirmed by
  grepping the markers (lines 40, 74, 247), each section carrying its own module docstring and
  its own imports positioned at the top of ITS section so it reads correctly as a standalone
  script if extracted. Reordering all imports to the physical top of the file would break that
  documented per-section readability without any compensating benefit (the file isn't executed
  as a single coherent module -- its own `if __name__ == "__main__"` block runs `main()`
  immediately on import, and section 3 imports `fastapi`, an optional extra). Added a scoped
  per-file-ignore for E402 on exactly this file, same shape and comment style as the N999
  entry, explaining the three-script-bundle reason. Confirmed via `ast.parse` the file remains
  syntactically valid Python (unchanged, since only pyproject.toml was touched, zero lines of
  the file itself edited).

  FULL-REPO VERIFICATION: `make lint` (the repo's own target, SRC=quack-core/src,
  TESTS=quack-core/tests, examples/) run fresh after all five commits: 755 errors, matching my
  own manual ruff invocation exactly and matching the arithmetic 875-95-2-12-4-7=755. Remaining
  755 broken down via --statistics: E501 266, ANN401 201, ANN001 114, ANN201 100, ANN202 32,
  C901 24, N803 18 -- exactly the seven classes explicitly NOT in this stream's scope, all
  present, none touched, none perturbed (each batch's own (file,rule) set-diff already
  individually confirmed this per-commit). `make test-fast` (the repo's own target, same
  PYTHONPATH convention as every prior round in this chain) run fresh after all five commits:
  135 failed / 1063 passed / 4 skipped / 14 errors -- byte-identical to the pre-round baseline
  carried in SOW-21 and to my own fresh pre-touch baseline this session. Every one of my
  touched test files' failing/erroring test names cross-checked against the known-stable
  baseline failure list; all 5 (3 in test_http_adapter.py, 2 in
  test_pandoc_integration_edge_cases.py) independently reconfirmed pre-existing via
  disposable-worktree A/B against the pre-A002 commit.

  NAMED DEBT (per RULING-232 s2's instruction): `repo-restructure` remains a named, unspawned
  lane -- not chartered by this ruling or this SOW, recorded here again so a future Master
  doesn't rediscover it from scratch. Also worth naming for whoever picks up N803 next: RULING-
  232 s3 explicitly declines to pre-decide N803's disposition (the fileId/Google-Drive-API-
  boundary cluster, a DIFFERENT root cause than N999's directory-naming fact) -- that is
  correctly left to whichever stream is evaluating it, per this stream's own out-of-scope list.

  Branch quackverse-lint-mypy-backlog/round9-mechanical @ 68770c2e, pushed to origin (own
  branch only, per RULING-007 standing clearance -- no push to main, no merge, no rebase).
ledger:
  - claim: n999-scoped-ignore-per-ruling-232
    state: SHIPPED
    commit: 7e456674
    gate: "ruff check --select N999 (scoped rule gate) + (file,rule) set-diff, per RULING-232 s2.5"
    check: "ruff check quack-core/src quack-core/tests examples --select N999, against this
      worktree post-edit -> All checks passed! (0 findings, down from 95 fresh-confirmed
      pre-edit, fire-proofed to fire only on __init__.py before choosing the tight glob).
      (file,rule) set-diff: exactly 95 N999 pairs removed, 0 pairs added, no other rule
      perturbed."
  - claim: fstring-py310-compat-fix
    state: SHIPPED
    commit: 2ee0ea01
    gate: "ruff check (syntax gate) + python3.13 A-B execution against the original syntax"
    check: "ruff check quack_core/prompt/strategies/core.py -> 0 invalid-syntax findings (only
      pre-existing E501s remain, out of scope). Behavioral: python3.13 (installed locally)
      executed the ORIGINAL buggy f-string expression standalone against 6 representative
      inputs and byte-diffed against the fixed version -- all 6 matched exactly, a true A-B
      execution not inference. test_prompt/ smoke suite 6/6 green (import-surface only per
      RULING-118 s2, no behavioral test existed for this function pre-round)."
  - claim: a002-builtin-shadowing-to-zero
    state: SHIPPED
    commit: 7021cf66
    gate: "ruff check --select A002 + make test-fast"
    check: "ruff check quack-core/src quack-core/tests examples --select A002 -> All checks
      passed! (0, down from 12 live-confirmed pre-edit -- spawn said 14, re-measured twice,
      12 is ground truth). Every rename's call sites grepped repo-wide before touching;
      4 keyword call sites in test_http_adapter.py and 6 in test_anthropic.py updated in the
      same commits as their renames. make test-fast: 135 failed/1063 passed/4 skipped/14
      errors, byte-identical to pre-round baseline; all 5 touched-file failures independently
      reconfirmed pre-existing via disposable git-worktree A-B against origin/main (git stash
      was tried first, caught mid-use per WORK-REPO.md's own warning from this chain's prior
      commit, popped back immediately with zero data loss, and abandoned in favor of the
      worktree method for all further before/after checks this round)."
  - claim: s110-bare-except-judged-not-blanket-suppressed
    state: SHIPPED
    commit: dee6de43
    gate: "ruff check --select S110 + make test-fast"
    check: "ruff check quack-core/src quack-core/tests examples --select S110 -> All checks
      passed! (0, down from 4). 3 sites kept as reasoned noqa suppressions (each comment states
      why silence is correct, not just that it's silenced); 1 site (pandoc/operations/
      html_to_md.py:433) upgraded to logger.debug matching the surrounding file's own
      established warning/debug pattern. make test-fast byte-identical to baseline after this
      commit (135/1063/4/14)."
  - claim: e402-examples-http-adapter-scoped-ignore
    state: SHIPPED
    commit: 68770c2e
    gate: "ruff check --select E402 + ast.parse"
    check: "ruff check examples --select E402 -> All checks passed! (0, down from 7, confirmed
      the only E402-firing file in examples/ via --statistics before touching). File read in
      full: 3 illustrative scripts bundled under # File: markers, each needing its own
      top-of-section imports to read as standalone -- reordering would break the documented
      pattern, so a scoped per-file-ignore was used (same lever RULING-232 authorized for
      N999), not a reorder. ast.parse confirms the file (untouched, only pyproject.toml
      edited) remains syntactically valid."
  - claim: whole-repo-lint-755-zero-regression
    state: SHIPPED
    commit: 68770c2e
    gate: "make lint"
    check: "make lint (repo's own target) -> Found 755 errors, matching 875-95-2-12-4-7=755
      exactly. --statistics breakdown: E501 266, ANN401 201, ANN001 114, ANN201 100, ANN202 32,
      C901 24, N803 18 -- the seven out-of-scope classes, all present and unperturbed (each
      batch's own (file,rule) set-diff already confirmed this per-commit, zero pairs ever added
      outside the targeted rule). make test-fast -> 135 failed/1063 passed/4 skipped/14 errors,
      byte-identical to the pre-round baseline carried in SOW-21 (n:21)."
genre: sow
---

# SOW — lint-mypy-backlog — Rev 18 (n:22) — round 9: five mechanical rule classes SHIPPED (N999/invalid-syntax/A002/S110/E402, 120 sites, 875 to 755)

**Created:** 2026-08-16 — **Status:** SHIPPED — **Lifecycle:** DECISION-RECORD — **Supersedes:** Rev 17 (n:21, `quackverse-lint-mypy-backlog-SOW-21-round8-contracts-plugins-cluster-shipped.md`)

## Summary for a fresh Claude with zero memory of this session

Round 9 of this chain, one of six parallel streams this session driving `make lint`
(875 -> target 0) and `make test` (135 failures -> target 0) on `main`. Unlike prior rounds
(directory-scoped ANN001/ANN201 clusters), this round's scope is five REPO-WIDE mechanical
rule classes, chosen because each is small, safe, and either has an existing ruling (N999,
RULING-232, cited throughout) or a clear single-file/single-root-cause shape (the f-string
bug, A002, S110, E402).

**Shipped, 5 commits on `quackverse-lint-mypy-backlog/round9-mechanical` @ `68770c2e`,
pushed to origin:**
1. `7e456674` — N999 (95→0) via RULING-232's scoped per-file-ignore, applied verbatim.
2. `2ee0ea01` — the 2 invalid-syntax f-string errors (py3.10 incompatibility) fixed with a
   true python3.13 A/B execution proving byte-identical output, not just reasoning.
3. `7021cf66` — A002 (12→0, not 14 — the spawn's figure had drifted, re-measured twice) across
   8 files, every rename's external keyword call sites grepped and updated in the same commit.
4. `dee6de43` — S110 (4→0), judged per-site: 3 reasoned noqa suppressions, 1 upgraded to
   `logger.debug`.
5. `68770c2e` — E402 (7→0) via a scoped per-file-ignore on `examples/http_adapter_usage.py`,
   which bundles three illustrative scripts under `# File:` markers — a documented pattern,
   not disorganization.

Whole-repo lint: 875 → 755 (exact arithmetic match). `make test-fast`: 135 failed / 1063
passed / 4 skipped / 14 errors — byte-identical to the pre-round baseline, confirmed via
`make`'s own targets, not just manual `ruff`/`pytest` invocations.

## A disclosed near-miss: git stash

Mid-round, while trying to snapshot the pre-A002-edit tree for a before/after test comparison,
I ran `git stash push` — the exact hazard WORK-REPO.md warns against, added by THIS chain's own
immediately-prior commit (`df4f9278`, `refs/stash` is shared across worktrees sharing one
`.git` dir). Caught it before any further operation touched the shared ref (`git stash list`
showed exactly one entry, matching my own message, no sibling collision this time), popped it
back immediately, and switched to the disposable-git-worktree method for every further
before/after check this round. No data was lost and no wrong verdict was reached, but it is
disclosed per the chain's own self-correction norm — the doctrine note this chain wrote last
round is correctly aimed at a mistake that is easy to make even having just read the warning.

## Named debt carried forward (per RULING-232 s4)

`repo-restructure` remains a named, unspawned lane — not chartered by this SOW. N803 (the
Google-Drive-API `fileId` cluster) is explicitly left undecided per RULING-232 s3, for
whichever stream is evaluating it.

## Resume pointer

No further work remains in this stream's round-9 scope (N999, the f-string bug, A002, S110,
E402 are all repo-wide zero). Branch ready for Master to merge alongside the other five
parallel round-9 seeds. Next lint-mypy-backlog work, if chartered, would need a fresh scope
assignment from Master — the remaining 755 errors (E501, ANN401, ANN001, ANN201, ANN202, C901,
N803) belong to other streams per this round's spawn.

— quackverse-lint-mypy-backlog stream seat, 2026-08-16
