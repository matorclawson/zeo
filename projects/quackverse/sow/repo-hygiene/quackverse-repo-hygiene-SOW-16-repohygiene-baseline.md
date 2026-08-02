---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 5
n: 16
predecessor: quackverse-repo-hygiene-SOW-15-repohygiene-baseline.md
legacy_name: SOW-RepoHygiene-baseline-Rev5.md
schema_rev: 12
created: 2026-07-13
updated: 2026-07-14
supersedes: 4
status: PROGRESS
lifecycle: HANDOVER
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: pending
last_head_work_repo: 717ea120
ledger:
  - claim: rulings-1-and-2-received
    state: FINDING
    commit: c5aa8df
    check: "Master ruled: RULING-1 mypy config-fix (mypy_path=quack-core/src plus explicit_package_bases=true, invoke -p quack_core), py.typed marker OUT-OF-SCOPE (public-API signal, belongs to repo-restructure/packaging) — prove config runs before landing, escalate if config alone genuinely cannot work. RULING-2 hygiene-check 6 sites: recon-per-site plus file a Rev for review BEFORE editing, no bulk-remove; some sites may route to owning integration charter. Baseline 2 alarming findings tracked separately."
  - claim: branch-cut-chore-repo-hygiene
    state: SHIPPED
    commit: 717ea120
    check: "git checkout -b chore/repo-hygiene from main at d60cafbe; pre-cut asserted HEAD=d60cafbe plus clean, post-cut asserted branch=chore/repo-hygiene, d60cafbe confirmed ancestor, main ref preserved at d60cafbe untouched. All 5 stages run here; lands via certified --no-ff per Master ASK-1."
  - claim: stage-1-ruff-format
    state: SHIPPED
    commit: 717ea120
    check: "make verify 1/8 format-check PASSES: ruff format --check quack-core/src quack-core/tests examples/ -> 438 files already formatted, 0 would-reformat (was 225 pre-commit). BEHAVIORAL inertness proof: pytest --collect-only signature byte-IDENTICAL before vs after format (diff of /tmp/rh-collect-before.txt and /tmp/rh-collect-after.txt was empty) — format changed nothing that collects. Truncation guard: numstat showed balanced rewraps (largest mime.py plus145/minus79, manifest.py plus59/minus116), no file gutted, no elision placeholder. 225 files staged by EXPLICIT scope path (no foreign file: SEAM-2 postmortem left untracked)."
  - claim: invalid-syntax-is-real-py310-incompat
    state: FINDING
    commit: 717ea120
    check: "The 2 baseline invalid-syntax findings are ONE real site: quack-core/src/quack_core/prompt/strategies/core.py line 457 — backslash escape inside an f-string EXPRESSION part, legal only on Python 3.12 plus (PEP 701). py_compile rc=0 on our 3.13 venv (so ruff format did NOT refuse it, Stage 1 unaffected), BUT pyproject requires-python greater-equal 3.10 and ruff target-version py310, so this file raises SyntaxError on the project MINIMUM supported Python. REAL breakage caught by the target-version lint, NOT a false positive and NOT stale config (they genuinely support 3.10). Targeted fix needed; tracked, does NOT block format/lint bulk."
---
# SOW — Repo Hygiene Baseline (Rev 5 — Stage 1 SHIPPED; rulings received; real 3.10 bug tracked)

**Created:** 2026-07-13 · **Last-updated:** 2026-07-14 · **Status:** `PROGRESS` · **Supersedes:** Rev 4

> Authored against schema_rev 12. Skill teaches Rev 11 (its own staleness, DOCS-SORT's).

## What SHIPPED this rev
**Stage 1 ruff format DONE, commit 717ea120** (on chore/repo-hygiene, cut from main at d60cafbe).
- 1/8 format-check now PASSES (0 would-reformat; was 225).
- Proven semantically inert the way Master ratified: the pytest --collect-only signature is byte-identical before and after the format (collection still dies only at the pre-existing QuackToolLifecycleMixin conftest import, nothing new). A format pass must not change what collects; it didn't.
- Truncation guard clean (balanced rewraps, no gutted file).
- Staged by explicit scope path, no foreign file swept in.

**Honest limitation of the inertness gate:** because collection is already broken (Stage 8 QuackToolLifecycleMixin blocker), I could not prove same set of tests still collects, only same collection error, no NEW error. That is the valid weaker signal Master ratified; the strong proof (full test-count identical) is unavailable until Stage 8 repairs collection. Not overclaiming it.

## Rulings received (acting on them)
- **RULING 1 (mypy):** config-fix only — mypy_path=quack-core/src plus explicit_package_bases=true in tool.mypy, invoke -p quack_core. py.typed marker is OUT of scope (PEP-561 public-API signal to downstream consumers, belongs to repo-restructure/packaging). Prove the config makes mypy produce a real type-check result before landing; if config alone genuinely cannot work without the marker, STOP and escalate.
- **RULING 2 (hygiene 6 sites):** recon each by-cause, file a Rev with the specific per-site fix for review BEFORE editing. No bulk-removal. The anthropic _is_test_environment is the tell, some sites exist because tests depend on the detection, so naive removal trades a hygiene fail for a test fail. Some may route to the owning integration charter.

## The two real-breakage-hiding-in-the-noise findings (tracked SEPARATELY from the 3331)
1. **invalid-syntax REAL 3.10 incompatibility** at prompt/strategies/core.py line 457 — a backslash escape inside an f-string expression, legal only on 3.12 plus. Compiles on our 3.13 venv (Stage 1 unaffected) but raises SyntaxError on the project declared minimum (3.10). Genuine bug the target-version py310 lint correctly caught. Targeted fix = pull the escape out of the expression. Does NOT block Stages 1-2. **Question for Master:** fix in this stream (small, on the path to lint-zero) or route to owning module? My lean: fix here, a 1-line targeted correctness fix squarely in make-the-gate-green.
2. **5 x F821 undefined-name** — not yet reconned (Stage-3 attention). Not autofixable. Each classified: real undefined name -> behavioral fix; runtime-injected/false-positive -> scoped noqa F821 with reason.

## Next actions (in order)
1. **Stage 2 ruff check --fix** the 259 safe-autofixable. Gate: (file,rule) SET-DIFFERENCE vs /tmp/rh-ruff-base.txt (1081 pairs) shows fixed classes GONE and nothing NEW; collection signature still identical (autofix can break a re-export/conditional-import — any NEW collection error means revert that fix, defer to Stage 3). NOT --unsafe-fixes.
2. **ASK-3 arch-check fallback drop** — its own small gate-plumbing commit.
3. **RULING-1 mypy config-fix** — apply config, prove -p quack_core yields a real type result, commit; then mypy errors become Stage-3 work.
4. **Stage 3** hand-fix non-autofixable by class (incl. F821s and core.py:457); **Stage 4/8** the QuackToolLifecycleMixin collection blocker by-cause; **RULING-2** hygiene recon plus file.
5. **Stage 5** make verify green from a FRESH checkout (not this venv — Finding-2 relocation is why the qualifier matters).

## Standing operator action
Push the sows trunk — hygiene revs 1-5 await origin. last_head_sow_repo pending clears on push. SEAM-2 postmortem untracked file is NOT mine.

## Resume pointer (fresh Claude starts HERE)
On chore/repo-hygiene at 717ea120 (Stage 1 format SHIPPED). Toolchain PROVEN (instruments via PYTHON -m). before-base /tmp/rh-ruff-base.txt = 1081 (file,rule) pairs (regenerate if /tmp cleared: ruff check quack-core/src quack-core/tests examples/ --output-format=json, key on filename plus code, drop line). Next = Stage 2 autofix, keyed by (file,rule) set-diff. Rulings 1 (mypy config, py.typed OUT) and 2 (hygiene per-site, file-before-edit) in flight, gate only Stages 3/mypy and 5/hygiene. Real bugs tracked: core.py:457 (3.10 f-string), 5x F821. Stage-8 collection blocker = QuackToolLifecycleMixin missing from quack_core.tools.mixins.lifecycle. DoD = make verify green from a FRESH checkout. last_head_work_repo 717ea120.
