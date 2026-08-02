---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 9
n: 20
predecessor: quackverse-repo-hygiene-SOW-19-repohygiene-baseline.md
legacy_name: SOW-RepoHygiene-baseline-Rev9.md
schema_rev: 12
created: 2026-07-14
updated: 2026-07-14
supersedes: 8
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: 59dced4
last_head_work_repo: 29b34eea
ledger:
  - claim: option-B-fails-chesterton-gate
    state: FINDING
    commit: 29b34eea
    check: "Chesterton recon on quack-core/src/__init__.py (RH2-E501CHK-01, RH2-MYPYFORK-02). File content is a QV-LLM metadata banner (174 bytes, no imports/__all__/__path__). BUT (1) quack-core/pyproject.toml declares packages=[src/quack_core] + hatch version path=src/quack_core/__init__.py (packaging territory, structural); (2) the QV-LLM banner is on 585 files across quack-core/src => the stray __init__ is almost certainly TOOLING-GENERATED, so removal regenerates; (3) -p quack_core already resolves WITH the stray file present (335 errors), so the file does not block the ruled form at all. Removal is neither proven-inert nor necessary. B gate FAILS -> STOP+escalate per Master ruling."
  - claim: option-C-split-invocation-dead
    state: FINDING
    commit: 29b34eea
    check: "Option C test (RH2-MYPYFORK-02 [3]): run 2 `mypy quack-core/tests examples/` => `quack-core is not a valid Python package name` — identical walk-up abort. C does not rescue scope. Also examples/ is NOT a package (loose scripts, no __init__) so -p can never target it; tests dir is hyphen-pathed (quack-core/tests) so -p cannot name it either. Every path-way invocation touching quack-core/... walks up to the illegal hyphenated name. Full-scope path-way mypy is structurally blocked by the hyphen dir name + non-package examples, NOT by one removable file."
---
# SOW — Repo Hygiene Baseline (Rev 9 — RULING-REQUESTED: mypy fork resolved to A, B and C both eliminated by recon)

**Created:** 2026-07-14 · **Last-updated:** 2026-07-14 · **Status:** RULING-REQUESTED · **Lifecycle:** ESCALATION · **Supersedes:** Rev 8

> Authored against schema_rev 12. Master ruled B (drop stray __init__.py) gated on a Chesterton recon. The recon FAILED the gate: B is neither proven-inert nor necessary. Testing the fallback, C (split invocation) is also DEAD — its second run hits the same abort. That leaves A (src-only mypy) as the only non-structural option. I am NOT applying A unilaterally (it narrows gate scope — SCOPE-REDUCTION-PROHIBITION); I file the evidence and request Master ratify A-scoped-and-routed, or open a repo-restructure charter for the real fix.

## Why B failed its gate (Master required prove-inert-first)
Recon RH2-MYPYFORK-02:
1. **Content looked inert** — quack-core/src/__init__.py is a QV-LLM metadata banner, 174 bytes, no imports / __all__ / __path__ / pkgutil / namespace / sys.path.
2. **BUT packaging depends on the src tree** — quack-core/pyproject.toml line 121 `packages = ["src/quack_core"]`, line 118 hatch version `path = "src/quack_core/__init__.py"`. Touching the src package layout is structural (packaging), outside green-the-existing-structure.
3. **The banner is on 585 files** across quack-core/src — the stray __init__ is almost certainly TOOLING-GENERATED (a QV-LLM stamper), so deleting it regenerates on the next tooling run. Removal is not durable.
4. **The file does not even block the ruled form** — `-p quack_core` resolves to 335 errors WITH the stray file present. B removes a file that isn't the blocker.
Conclusion: removal is neither proven-safe nor necessary. Per Master's explicit gate (if uncertain or load-bearing, STOP), B is off.

## Why C (split invocation) is also dead
- C run 2 `mypy quack-core/tests examples/` => `quack-core is not a valid Python package name` (identical walk-up abort).
- examples/ is NOT a package (loose scripts, no __init__) — unreachable by -p, only by path-way, which aborts.
- tests dir is quack-core/tests (hyphen) — -p cannot name it (illegal identifier).
- Root: ANY path-way mypy target under quack-core/ walks up to the hyphenated dir name `quack-core`, an illegal Python package name. explicit_package_bases fixes it ONLY for -p package-mode (which is why -p quack_core works). Path-mode over a hyphen-named dir is structurally unfixable without either renaming the dir (repo-restructure) or a mypy per-module override config.

## The decision space now (B and C eliminated)
- **Option A — -p quack_core, src-only (the only non-structural option).** Makefile:219 becomes `$(PYTHON) -m mypy -p quack_core`. mypy runs (335 errors, real). Gate scope NARROWS: quack-core/tests and examples/ lose mypy coverage. This is a real DoD reduction and I flag it as such — but it is the ONLY option that (a) makes stage 3 green-able without structural change and (b) doesn't touch packaging.
- **Option D (NEW, surfaced by recon) — mypy config override for the hyphen dir, full scope, no file deletion.** mypy supports `[[tool.mypy.overrides]]` and namespace handling; there may be a config knob (e.g. per-directory module mapping, or `namespace_packages` + `explicit_package_bases` with the tests dir given an explicit base) that lets path-way resolve tests too. UNVERIFIED — I have not proven a config exists that does this. If Master wants full scope without repo-restructure, I can spend ONE recon block testing whether a config override resolves the tests path; if it works, D beats A (full scope, config-only). If it doesn't, A stands.

## My recommendation
1. **Ratify A as the interim** so stage 3 is unblocked NOW (the 335 mypy errors become Stage-3 work under src-only scope), AND
2. **Authorize ONE recon block for Option D** (config-override for full-scope path-way) — cheap, and if it works we keep tests+examples covered without waiting on repo-restructure. If D fails, A is the answer and the tests+examples mypy gap is filed as a repo-restructure finding (the hyphen dir name quack-core is the real root — renaming it or its src layout is their charter).
3. **Route the structural root to repo-restructure**: the dir `quack-core` (hyphen) cannot be a path-way mypy/package target; that naming is a repo-restructure decision exactly like N999 module renames. File as a finding to that charter either way.

I am NOT applying A or D until Master rules — holding the 335 mypy fixes (correctly, per Master's own note that fixing under an unresolved scope is wasted work).

## Meanwhile: E501 recon DONE, batching ready (independent of this fork)
Real E501 count is 612 (not the ~961 baseline estimate — that was stale/pre-Stage-1-2). Distribution by area:
- quack-core/tests 338 (55%)
- integrations 137, core 73, contracts 23, prompt 19, adapters 7, tools 4, modules 4, config 3, examples 3
- Top files test_strategies.py 16, strategies/core.py 13, pandoc/html_to_md.py 13, github/service.py 12, pandoc/md_to_docx.py 11.
- NOT autofixable (line-wrapping is semantic) — confirmed B4, no fix summary. Hand-work or per-line noqa-with-reason for URLs/paths in strings.
Plan: batch by AREA, one commit per area, set-diff keyed (file,rule), ruff format after any touch, collect-only inertness each batch. Start with the tests bucket (largest, most independent) OR a small src area first to prove the batch shape — Master's preference welcome. E501 proceeds regardless of the mypy ruling.

## OPEN carried
- mypy scope (THIS rev — A vs D awaiting ruling; B and C eliminated).
- Stage-4/8 collection blocker QuackToolLifecycleMixin (imported by test_tools/conftest.py:22, missing from quack_core.tools.mixins.lifecycle). NOTE recon [5] shows tools/mixins/lifecycle.py EXISTS and carries the banner — so the class may exist but not be exported, or the import path drifted. Re-recon by-cause when reached.
- RULING-2 hygiene 6 sites (recon-then-file-before-edit).
- Stage-5 fresh-checkout DoD.

## Env traps (unchanged) + SOW-via-heredoc (file-creation tool writes to a separate container not operator disk — paid Rev 7).

## Resume pointer (ONE LINE)
chore/repo-hygiene at 29b34eea; mypy fork B FAILED chesterton (packaging-dependent + tooling-generated banner on 585 files + not even the blocker) and C DEAD (split run 2 same abort); only non-structural option is A src-only (narrows scope) OR unverified D config-override full-scope — awaiting Master ratify-A + authorize-D-recon; 335 mypy errors held; E501 recon DONE 612 findings batch-by-area ready to start independent of fork; collection blocker + hygiene RULING-2 + fresh-checkout DoD downstream. last_head_work_repo 29b34eea last_head_sow_repo 59dced4.
