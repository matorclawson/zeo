---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 1
n: 12
predecessor: none
legacy_name: SOW-RepoHygiene-baseline-Rev1.md
schema_rev: 12
created: 2026-07-13
updated: 2026-07-13
supersedes: none
status: DRAFT
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse
branch: main
last_host: riverar
last_head_sow_repo: pending
last_head_work_repo: d60cafbe
ledger:
  - claim: baseline-debt-quantified
    state: FINDING
    commit: d60cafbe
    check: "make verify FAILS at [1/8] format-check (226 files would reformat) and lint (3333 ruff errors, ~182-260 autofixable). Tests [8/8] also failing (cause UNRECONNED). Proven PRE-EXISTING: format 225 on baseline cc0485df vs 226 on merged d60cafbe (delta = the one rescued examples file, now formatted → parity 225==225). The 3-stream merge added ZERO net debt; this is the repo's own pre-existing condition."
  - claim: stage-1-format
    state: DRAFT
    commit: pending
    check: "ruff format across the configured scope (quack-core/src quack-core/tests examples/ + any others make verify checks) → format-check [1/8] passes (0 would-reformat). ONE commit. Semantically inert. Behavioral proof: full test suite result-count IDENTICAL before/after (format changes nothing runtime)."
  - claim: stage-2-lint-autofix
    state: DRAFT
    commit: pending
    check: "ruff check --fix (the ~182-260 safe-fixable) → one commit; then FULL TEST SUITE re-run proves no behavior changed (autofix is usually-not-always safe). Any test that flips red = revert that fix, hand-review. NOT --unsafe-fixes in this stage."
  - claim: stage-3-lint-handfix
    state: DRAFT
    commit: pending
    check: "the non-autofixable remainder, batched BY ERROR CLASS (one commit per class: e.g. all no-untyped-def, then all type-arg, etc.), each batch gate-checked. --unsafe-fixes only per-class with review. lint → 0 (or an explicit, enumerated, per-file-ignored residue with reasons)."
  - claim: stage-4-tests-green
    state: DRAFT
    commit: pending
    check: "RECON FIRST (why do they fail — collection errors? missing testpaths like quackster/tests? stale fixtures? real regressions?), THEN fix by cause. Known pre-flagged: quackster/tests missing testpath, quack-runner/tests broken-collection (imports quack_core.workflow.results — wrong path), dual pytest config (pytest.ini wins over pyproject). DoD: pytest collects + passes green."
  - claim: make-verify-green-on-fresh-checkout
    state: DRAFT
    commit: pending
    check: "THE DoD. From a FRESH clone/checkout of main: make install (or documented setup) → make verify passes ALL 8 stages (format, lint, typecheck, tests, +arch-check runnable — the main venv must provision import-linter + editable quack-core, the gap found at d60cafbe). Green means green from clean."
---
# SOW — Repo Hygiene Baseline (Rev 1 — CHARTER: make `main` pass `make verify`)

**Created:** 2026-07-13 · **Last-updated:** 2026-07-13 · **Status:** `DRAFT` (charter handed down by Master; the next little Claude executes it staged, gated, one concern per commit)

> **Authored against `schema_rev: 12`.** (Skill still teaches Rev 11 — its own §13 staleness, routed to DOCS-SORT, not this stream's to fix.)

## Why this stream exists (the mission, plainly)
Three feature streams (A core/fs, B forward-fixes, C linters) shipped and merged into `main` (`d60cafbe`), each **correctly certified on a SCOPED gate** and each **correctly refusing to absorb** the repo's pre-existing debt as out-of-scope. That was right per-stream — a stream must not reformat 226 files it didn't touch. But the consequence is now visible at the trunk: **`main` does not pass `make verify`.** It carries 3333 lint errors, 226 unformatted files, and failing tests — and it always did (proven pre-existing: baseline `cc0485df` had 225 format-dirty files vs our merge's 225 after our one file was formatted; zero net new debt from the merge).

This is a **public, open-source monorepo.** It should meet a public standard. And every future little Claude that works here pays an "archaeology tax" — attribute-every-red mine-vs-pre-existing-vs-foreign — *because* the baseline is dirty. **A clean baseline turns `make verify` back into a real, trustworthy gate** ("done means the gate passes") instead of an exercise in explaining away thousands of pre-existing reds. This stream fixes the GROUND every future stream stands on. It is the highest-leverage work available: it pays for itself on every stream that follows.

## The ONE hard scope boundary (read this twice)
**This stream makes the EXISTING structure clean and green. It does NOT change the structure.**

The monorepo has aspirational/near-empty package dirs (`quack-agents`, `quack-chat`, `quack-integrations`, `quack-showrunner` — mostly stubs; 534 of 653 files live in `quack-core`). Restructuring — moving modules out of `quack-core` into `quack-integrations`, deciding stubs-vs-delete, reshaping the public API surface — is **ARCHITECTURE, not hygiene.** It is a separate, chartered, DESIGNED initiative (`repo-restructure`, not yet written) that happens **only after this stream lands green**, for three reasons:
1. Moving modules breaks imports repo-wide and **invalidates the very directional contracts Track C just built** (`.importlinter`).
2. On a repo that isn't green, you cannot distinguish a restructure-regression from pre-existing breakage — you'd be debugging blind.
3. It changes the **public API** of an open-source package — a design decision requiring its own recon + ruling, not a cleanup reflex.

**Green first. Restructure second. NEVER simultaneously.** If this stream feels tempted to move a file to fix a lint error, that is the scope boundary firing — STOP, record it as a `repo-restructure` finding, fix the lint in place or per-file-ignore it, move on. Circle of control (§7).

## The staged plan (each stage = its own commit(s), gated, in order)
Order matters: safest-and-largest first, so the diff shrinks before the hard manual work.

**Stage 1 — `ruff format` the tree (safest, largest, do first).**
Formatting is semantically inert. One `ruff format` pass over the configured scope → `[1/8] format-check` passes, 226→0. ONE reviewable commit. **Gate:** full test suite result-count IDENTICAL before/after (format cannot change runtime; if a test flips, something is very wrong — stop). This single commit clears the biggest gate.

**Stage 2 — `ruff check --fix` the safe-autofixable (~182–260).**
The autofixable subset. One commit. **Gate:** re-run the FULL test suite — autofixes are *usually* safe, not *always* (an unused-import removal can break a re-export; an import-sort can shift a conditional import). Any test that flips red → revert THAT fix, hand-review it in Stage 3. **Do NOT use `--unsafe-fixes` here.**

**Stage 3 — hand-fix the non-autofixable remainder, batched by error class.**
The real work. Batch by rule code (all `no-untyped-def` in one commit, all `type-arg` in the next, etc.) so each commit is one concern and reviewable. `--unsafe-fixes` allowed *per-class, with review*. Anchored count-checked edits, NEVER a blanket regex sweep (the banked lesson: a `\bdict\b` sweep corrupts `dict()` calls — read each site). **Gate per batch:** lint count drops by that class's count, tests stay green. DoD: lint → 0, OR an explicitly enumerated, per-file-ignored residue where each ignore has a written reason (a lying-clean `# noqa` with no reason is banned).

**Stage 4 — the failing tests (RECON before fixing).**
Do NOT guess. First recon *why* they fail — collection errors vs stale fixtures vs real regressions. Known pre-flagged causes from prior streams' findings:
- `pytest.ini` `testpaths` → nonexistent `quackster/tests` (missing path)
- `quack-runner/tests/test_workflow/*` import `quack_core.workflow.results` — a module path that doesn't exist (written against an old pre-rename layout; fail collection)
- Dual pytest config: `pytest.ini` WINS over `pyproject.toml`'s config (a wart — pick one)
Fix by cause, each a scoped commit. DoD: pytest collects cleanly and passes green.

**Stage 5 — `make verify` green from a FRESH checkout (the DoD).**
The whole point. From a clean clone: the documented setup (`make install` / `uv pip install -e`) provisions the venv — including **import-linter + editable `quack_core`** so `make arch-check` runs (the gap found at `d60cafbe`: main's venv had neither, so C's contracts couldn't run as the trunk cert). Then `make verify` passes ALL stages. Green means green from clean, not green-on-one-lucky-venv.

## Rulings the executing Claude does NOT need to ask (pre-granted)
- **`ruff format` the whole tree** — GRANTED (Stage 1). This is the repo-wide reformat every feature stream correctly declined; it IS this stream's scope.
- **`ruff check --fix`** for the safe set — GRANTED (Stage 2), gated on tests staying green.
- **types-PyYAML / import-linter in the main venv** — GRANTED (already A-ruled as dev-deps; ensure the setup target installs them).

## Rulings the executing Claude MUST escalate (do not self-author)
- **Any file MOVE or package restructure** → STOP, escalate. That's `repo-restructure`, not this stream. (The scope boundary above.)
- **Deleting a stub package dir** (`quack-agents`, `quack-chat`, etc.) → escalate. Stub-vs-delete is a `repo-restructure` design call.
- **Deleting a failing test** (vs fixing it) → escalate. A deleted test is lost coverage; Master rules whether it's dead-code or needs repair.
- **Changing public API** to satisfy a lint → escalate. Public surface on an OSS repo is a design decision.
- **`--unsafe-fixes` on a whole class without per-site review** → escalate if the class is behavioral.

## Concurrency ruling (Master, this session)
**ONE stream runs until this SOW lands green.** On a repo that fails `make verify`, parallel streams each independently fight the same 3333 errors and none can cleanly certify — the archaeology tax, multiplied. This stream is the BLOCKER-REMOVER for productive parallelism: once `make verify` passes on `main`, multiple streams can run again because each gets a real gate. So this is not a throughput sacrifice — it is the unlock that earns parallelism back for every stream after it.

## Environment notes (banked from the session that produced this)
- Operator shell zsh; `cat` may be aliased to `bat` (breaks `&&`-chains → use `sed -n`/`/bin/cat`). No `!` inside double-quoted echoes (zsh history-expansion — cost real blocks).
- Interpreter ALWAYS absolute `$WT/.venv/bin/python`; a bare tool-count (`grep -c`) can't tell clean from didn't-run — show the tool's own summary line as proof-of-run.
- venvs are `uv`-created: NO `pip` bin script — use `uv pip` or `python -m pip`.
- `--no-incremental` / bust `.mypy_cache` when mypy dissents from file+diff+behavioral agreement.
- Flat commit messages only (no parens/arrows/`!` — zsh continuation).
- A DIFF-CLEAN lint gate is a (file,rule) SET-DIFFERENCE vs base, never a count (a net-favorable count hides a swap).

## Resume pointer (fresh Claude starts HERE)
Boot §1: worktree `quackverse` (the MAIN checkout, currently ON `main` at `d60cafbe`, the merge — verify origin does NOT yet have it if unpushed, or that it does if Master pushed it; confirm live). This stream works ON `main` directly OR on a `chore/repo-hygiene` branch cut from main — Master rules which at kickoff (a branch is safer for review; direct-on-main is faster but riskier for a public repo). Execute Stage 1→5 IN ORDER, one concern per commit, tests green after each mutating stage. Do NOT restructure — green the existing shape. `make verify` green from a fresh checkout is the DoD. SOWs commit to `sovereignagents-sows/quackverse/repo-hygiene/` (NEW dir — see Master's directory note). last_head_work_repo `d60cafbe`.
