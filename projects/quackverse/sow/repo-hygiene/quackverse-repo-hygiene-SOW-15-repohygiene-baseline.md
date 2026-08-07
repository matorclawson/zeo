---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 4
n: 15
predecessor: quackverse-repo-hygiene-SOW-14-repohygiene-baseline.md
legacy_name: SOW-RepoHygiene-baseline-Rev4.md
schema_rev: 12
created: 2026-07-13
updated: 2026-07-13
supersedes: 3
status: RULING-REQUESTED
resolved_by: "ruling: RULING-111"
lifecycle: ESCALATION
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
  - claim: master-rulings-received-recorded
    state: FINDING
    commit: c5aa8df
    check: "Master ruled Rev 3 all three asks: ASK1 BRANCH (cut chore/repo-hygiene from main at d60cafbe, all 5 stages there, land via certified --no-ff); ASK2 SPLIT (only gate-plumbing Makefile fixes are mine, test = does make verify mis-run/fail-to-run a stage; broad audit is separate makefile-hardening charter; Finding-2 venv-relocation routed there NOT fixed here); ASK3 DROP the dead arch-check fallback. Baseline read approved. Recorded in prose below."
  - claim: true-8-stage-baseline-captured
    state: FINDING
    commit: d60cafbe
    check: "Read-only, no mutation (git status clean, writes to /tmp only). S1 format 225 would reformat. S2 ruff 3331 errors (259 fix-safe, 718 unsafe-hidden), 1081 unique file-rule pairs at /tmp/rh-ruff-base.txt. S3 mypy CANNOT RUN (invocation bug). S4 arch-check PASS 4/0. S5 hygiene-check FAIL 6 test-detection sites in prod. S6 secrets PASS. S7 plugin-boundary PASS. S8 tests single collection ImportError QuackToolLifecycleMixin."
  - claim: mypy-stage3-invocation-broken-fixes-falsified
    state: FINDING
    commit: d60cafbe
    check: "Makefile line 219 'PYTHON -m mypy quack-core/src quack-core/tests examples/' fails 'quack-core is not a valid Python package name' (hyphen path root plus tool.mypy config). THREE invocations tried, ALL failed with THREE different errors byte-proven: path way -> invalid package name; -p quack_core -> missing py.typed marker; --explicit-package-bases quack-core/src/quack_core -> still invalid package name. Candidate fixes FALSIFIED; correct fix NOT yet proven. Gate-plumbing mine per Master test BUT candidate fixes touch packaging semantics py.typed and package-base layout that brush scope. RULING REQUESTED."
  - claim: hygiene-check-stage5-six-sites-behavioral
    state: FINDING
    commit: d60cafbe
    check: "make hygiene-check FAILS (text shows make Error 1; piped rc=0 is tail exit not make, the section-2 pipe trap, read text not rc). 6 test-detection sites in PRODUCTION code: pandoc md_to_docx.py 482 528; pandoc utils.py 410; llms anthropic.py 67 70 78 (inspect.stack, pytest in sys.modules, _is_test_environment). Fixing = moving test-awareness out of prod = BEHAVIORAL code change not a lint autofix. NOT in charter known-issues. RULING REQUESTED whether this stream or escalation."
---
# SOW — Repo Hygiene Baseline (Rev 4 — rulings received, true baseline recorded, TWO new gate-blockers need a ruling)

**Created:** 2026-07-13 · **Last-updated:** 2026-07-13 · **Status:** `RULING-REQUESTED` · **Supersedes:** Rev 3 (`c5aa8df`)

> Authored against schema_rev 12. Skill teaches Rev 11 (its own staleness, DOCS-SORT to fix).

## Master Rev-3 rulings — RECEIVED, recorded (acting on these)
- **ASK 1 BRANCH.** Cut chore/repo-hygiene from main at d60cafbe; all 5 stages on the branch; land via certified --no-ff merge Master reviews as one diff. main stays at d60cafbe until certified green.
- **ASK 2 SPLIT.** Only Makefile fixes on the critical path to a trustworthy make verify are mine — test: does make verify mis-run or fail-to-run a stage because of it? Yes mine; No (robustness/polish/relocation) the separate makefile-hardening charter. Rev-2 Finding 2 (venv-relocation) routed to makefile-hardening, NOT fixed here.
- **ASK 3 DROP the dead fallback.** arch-check calls lint-imports and nothing else. Lands as its own small gate-plumbing commit.
- **Baseline read approved**, taken below.

## The true 8-stage baseline (read-only, no mutation — charter only knew stages 1-2)
| Stage | Result on d60cafbe |
|---|---|
| 1 format-check | 225 files would reformat |
| 2 ruff lint | 3331 errors (259 fix-safe, 718 unsafe-hidden); 1081 unique file-rule pairs |
| 3 mypy strict | CANNOT RUN — invocation bug (RULING 1) |
| 4 arch-check | PASS 4 kept 0 broken |
| 5 hygiene-check | FAIL 6 test-detection sites in prod (RULING 2) |
| 6 hygiene-secrets | PASS |
| 7 plugin-boundary | PASS |
| 8 tests | collection ImportError QuackToolLifecycleMixin missing (single blocker; charter pre-flagged causes not reached, collection aborts here first) |

**Before-base artifact:** /tmp/rh-ruff-base.txt — 1081 unique file-rule pairs, line numbers discarded. Stage 1/2 set-difference keys on this after the reformat moves every line (Track A key lesson). Top classes: E501 973, ANN201 690, ANN001 628, ANN401 159, I001 142, N999 96. Note 1081 pairs vs 1082 histogram rows — 2 invalid-syntax findings carry an empty code string collapsing one key; confirm on diff, not hand-wave. Also 2 invalid-syntax and 5 F821 undefined-name may be real breakage not style — flagged for Stage-3/4.

## RULING 1 — mypy Stage-3 invocation broken, candidate fixes FALSIFIED
Gate-plumbing (mine per your test — make verify fails-to-run Stage 3). Will not ship a guess: three invocations tried, all failed, three different errors:
- path way (-m mypy quack-core/src ...) -> quack-core is not a valid Python package name (hyphen in derived package root, tool.mypy active).
- -p quack_core -> missing py.typed marker — mypy refuses without it.
- --explicit-package-bases quack-core/src/quack_core -> still invalid package name (wrong base dir).

Real fix is one of: mypy with package base set to quack-core/src (so quack_core is valid under it) via correct explicit-package-bases plus mypy_path; OR add py.typed marker and use package-mode. The py.typed option is a packaging/public-surface change (declares the package type-complete to downstream consumers, an OSS API signal), brushing scope. **Ask:** (a) approach config/invocation vs py.typed; (b) is adding py.typed in-scope here or repo-restructure/makefile-hardening. **My lean:** config-fix first (mypy_path=quack-core/src plus explicit_package_bases=true in tool.mypy, invoke -p quack_core) — pure gate-plumbing, no public-surface change; escalate to py.typed only if config alone cannot make mypy run. Will prove the fix runs before landing (no repeat of three-falsified-guesses).

## RULING 2 — hygiene-check 6 sites are a behavioral code change, not a lint fix
make hygiene-check fails on 6 production sites detecting test context (inspect.stack, pytest in sys.modules, _is_test_environment): pandoc/operations/md_to_docx.py 482 528, pandoc/operations/utils.py 410, llms/clients/anthropic.py 67 70 78. Removing them = moving test-awareness into tests or injecting = a behavioral change to production modules, heavier than format/lint-autofix, not in charter known-issues. **Ask:** this stream (required for green) or escalation (behavioral edits to pandoc/llms, something may depend on the test-detection). **My lean:** on the critical path to green so this stream's in principle — BUT real behavioral surgery on 3 modules; the anthropic _is_test_environment looks load-bearing for test mocking. Propose: recon the 6 sites by-cause and file a Rev with the specific fix per site for your review BEFORE editing, rather than bulk-removing test-detection. Do not want to break test infrastructure to satisfy a hygiene gate.

## What I do NOT need a ruling on (proceeding)
Stage 1 ruff format, Stage 2 ruff check --fix safe set, Stage 3-lint hand-fixes, and Stage 8 the QuackToolLifecycleMixin collection fix (real missing symbol, tests work by-cause) are all in-charter. The two rulings above EXCEED format-plus-autofix-plus-fix-tests. I can start Stage 1 on the branch immediately and pursue the rulings in parallel — Stage 1 is independent of both.

## Immediate next actions (not blocked on the rulings)
1. Cut chore/repo-hygiene from main at d60cafbe, one step per block.
2. Stage 1 ruff format — one commit; gate = test result-count identical before/after. Tests currently fail collection, so the format-inertness proof becomes collect-only delta identical (no NEW collection errors), since a green test count is not available until Stage 8.
3. Land the ASK-3 arch-check fallback drop as its own small commit.
Rulings 1 and 2 gate only Stages 3 (mypy) and 5 (hygiene) — not Stage 1.

## Standing operator action
Push the sows trunk — 5 sow commits await origin (Rev 1 b2b3fa3, Rev 2 f068bdb, Rev 3 c5aa8df, Rev 4 this). SEAM-2 postmortem untracked file is NOT mine. last_head_sow_repo pending clears on push.

## Scope boundary (unchanged)
Green the EXISTING structure. No module moves, no stub deletion, no public-API change. Open question to you: does a py.typed marker (RULING 1) count as public-API? Treat as possibly-yes, lean config-fix-first to avoid it.

## Resume pointer (fresh Claude starts HERE)
Boot section 1, quackverse about to be on branch chore/repo-hygiene cut from main at d60cafbe. Toolchain PROVEN. Rulings received (branch/split/drop). True 8-stage baseline captured; before-base at /tmp/rh-ruff-base.txt (1081 file-rule pairs — regenerate if /tmp cleared: ruff check --output-format=json keyed on file plus code). Two NEW gate-blockers need Master: mypy Stage-3 invocation (fixes falsified, lean config-fix), hygiene-check Stage-5 6 sites (behavioral, lean recon-then-per-site-fix). Stage 1 ruff format is unblocked — start there. Stage 8 first blocker = QuackToolLifecycleMixin missing from quack_core.tools.mixins.lifecycle. DoD = make verify green from a FRESH checkout, not this venv. last_head_work_repo d60cafbe.
