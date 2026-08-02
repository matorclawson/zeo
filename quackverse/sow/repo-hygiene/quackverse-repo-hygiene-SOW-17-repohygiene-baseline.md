---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 6
n: 17
predecessor: quackverse-repo-hygiene-SOW-16-repohygiene-baseline.md
legacy_name: SOW-RepoHygiene-baseline-Rev6.md
schema_rev: 12
created: 2026-07-13
updated: 2026-07-14
supersedes: 5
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
last_head_work_repo: b7c8c589
ledger:
  - claim: stage-1-ruff-format
    state: SHIPPED
    commit: 717ea120
    check: "make verify 1/8 format-check PASSES (438 formatted, 0 would-reformat). Inertness: pytest --collect-only signature byte-identical before/after. Truncation guard clean. 225 files, explicit-scope add."
  - claim: stage-2-lint-autofix
    state: SHIPPED
    commit: 906cff5a
    check: "ruff check --fix safe set. (file,rule) SET-DIFF vs base: 255 pairs REMOVED, 0 ADDED (proven no swap via /tmp/rh_setdiff.py). Removed classes I001 136 W292 69 E501 12 F401 11 E701 9 UP 16 F811 1. Collection identical. NOT --unsafe-fixes."
  - claim: stage-2-completion-format-reconcile
    state: SHIPPED
    commit: 7e8ed79b
    check: "ruff check --fix left 2 files (results.py mime.py) reformattable (the --fix/format interaction). Ran ruff format on those 2 -> format-check restored GREEN. Collection identical. BANKED LESSON every --fix batch must be followed by ruff format before commit."
  - claim: archcheck-dead-fallback-dropped
    state: SHIPPED
    commit: b7c8c589
    check: "Master ASK-3. Makefile 387 dead fallback removed (importlinter has no __main__), kept lint-imports console script. BEHAVIORAL proof make arch-check -> Contracts 4 kept 0 broken arch OK. Anchored tab-safe edit count-asserted 1 occurrence. Diff 1 line. Invocation-repair not structural."
  - claim: lint-remaining-2675-stage3-work
    state: FINDING
    commit: b7c8c589
    check: "After Stages 1-2 ruff reports 2675 findings remaining (down from 3331) all non-autofixable (0 --fix available; 718 --unsafe-fixes hidden). Dominant classes for Stage 3 batching E501 ~961 ANN201 690 ANN001 628 ANN401 159 N999 96 plus S-security classes B904 C901 F841 F821. Stage-3 hand-fix workload batched one class per commit."
---
# SOW — Repo Hygiene Baseline (Rev 6 — HANDOVER checkpoint: Stages 1-2 + arch-check SHIPPED, clean resume)

**Created:** 2026-07-13 · **Last-updated:** 2026-07-14 · **Status:** `PROGRESS` · **Lifecycle:** `HANDOVER` · **Supersedes:** Rev 5

> Authored against schema_rev 12. Checkpoint filed deliberately (§9) BEFORE the heavy Stage-3 batching — long session at a good stopping point; a clean handoff beats a degraded push into 2675 behavioral fixes near a fracture point.

## SHIPPED this session (all on chore/repo-hygiene, cut from main at d60cafbe; main UNTOUCHED)
| Commit | What | Gate proof |
|---|---|---|
| 717ea120 | Stage 1 ruff format (225 files) | 1/8 format-check green; collect-only signature identical (inert) |
| 906cff5a | Stage 2 ruff check --fix safe set | (file,rule) set-diff 255 removed 0 added; collection identical |
| 7e8ed79b | Stage 2 completion (format the 2 --fix-touched files) | format-check restored green |
| b7c8c589 | ASK-3 arch-check dead-fallback drop | make arch-check 4 kept 0 broken |

**Net progress:** lint 3331 -> 2675 (656 cleared, proven zero-swap). Gates green/healthy 1/8 format, 4/8 arch-check. Reduced 2/8 ruff.

## Current 8-stage gate state
- 1/8 format-check GREEN
- 2/8 ruff lint 2675 remaining (Stage 3 work)
- 3/8 mypy still CANNOT RUN — RULING-1 config-fix not yet applied (NEXT action)
- 4/8 arch-check GREEN (just fixed)
- 5/8 hygiene-check FAIL (6 test-detection sites; RULING-2 recon-then-file-before-edit)
- 6/8 hygiene-secrets GREEN
- 7/8 plugin-boundary GREEN
- 8/8 tests collection ImportError QuackToolLifecycleMixin missing

## /tmp artifacts (regenerate if cleared)
- /tmp/rh-ruff-base-raw.json — BEFORE-base ruff JSON (pre-Stage-1); 1082 unique (file,rule) / 3331 total. For ongoing set-diffs use the CURRENT tree as the new per-batch base.
- /tmp/rh_setdiff.py — the (file,rule) set-diff script (before vs after JSON). Reusable per batch.
- /tmp/rh-collect-before.txt — collection-error signature baseline (the QuackToolLifecycleMixin abort). Every mutating batch diffs post-collect against this; identical = inert.
- Gate METHOD (Master-mandated) key on (filename, rule-code) NEVER line NEVER raw count. A batch is clean iff its class is GONE and nothing NEW appears.

## NEXT ACTIONS (ordered, each with its gate) — resume HERE
1. **RULING-1 mypy config-fix (first — unblocks 3/8).** Add to [tool.mypy] in pyproject.toml: mypy_path = quack-core/src plus explicit_package_bases = true; Makefile typecheck invokes PYTHON -m mypy SRC TESTS examples/, may also need -p quack_core (Master ruled form). PROVE IT RUNS before committing: mypy must produce a real type result (errors or clean) NOT an invocation error. Three invocations already FALSIFIED — the config sets the base so -p quack_core resolves. py.typed is OUT of scope (Master fenced it); if config alone cannot make mypy run STOP and escalate, do NOT add the marker. Once running the mypy errors are Stage-3 lint-class work.
2. **Stage 3 hand-fix the 2675 non-autofixable BATCHED one class per commit.** Order safest/highest first E501 line-length, then ANN annotation classes (~1477 of 2675), then N999 invalid-module-name (CAUTION rename is public-API/structural — likely per-file-ignore not rename, check scope, likely escalate), then S security classes (RECON each hardcoded-password — many false positives on param names like token/password, real ones escalate), B904, C901. Per-batch gate (file,rule) set-diff class gone plus nothing new; run ruff format after each --fix batch; collection identical; one class per commit. --unsafe-fixes only per-class with review.
3. **2 tracked real-bugs (Stage-3 alongside):** (a) prompt/strategies/core.py:457 backslash-n in f-string expression breaks on py3.10 (real incompat, targeted 1-line fix pull the escape out). Master question OPEN fix-here (lean) or route. (b) 5x F821 undefined-name — recon each real->behavioral fix, runtime-injected->scoped noqa F821 with reason.
4. **Stage 4/8 collection blocker.** QuackToolLifecycleMixin missing from quack_core.tools.mixins.lifecycle (imported by quack-core/tests/test_tools/conftest.py:22). RECON by-cause first (renamed/removed in merge? stale test?). Fix by cause. Only after collection clean can the FULL suite run and the strong format-inertness proof (test-count identical) become available. Charter other pre-flagged causes (quackster/tests testpath, quack_core.workflow.results) NOT reached yet — re-check after unblock.
5. **RULING-2 hygiene-check 6 sites.** Recon each by-cause (what does each guard, what breaks if removed, is a test depending on it), FILE A REV proposing per-site fix, WAIT for Master per-site ruling BEFORE editing. Sites pandoc/operations/md_to_docx.py 482 528, pandoc/operations/utils.py 410, llms/clients/anthropic.py 67 70 78. Do NOT bulk-remove.
6. **Stage 5 the DoD.** make verify green from a FRESH checkout (clone, make setup, make verify all 8 green). NOT green-on-this-venv (this copy has the relocation quirk Finding-2 routed to makefile-hardening; a fresh clone will not). Prove green where a fresh Claude actually boots.

## Then certification plus merge
When all 8 green from a fresh checkout: file a CLOSEOUT rev, request Master --no-ff merge of chore/repo-hygiene into main (Master certifies twice). Only Master merges/pushes.

## Env traps (banked, paid this session)
- cat aliased to bat (cat -A rendered as bat). Use sed -n / /bin/cat.
- No complex python -c in a paste — a foreign fragment spliced into one this session. ALL logic to script-to-disk via quoted heredoc, no nested quotes.
- Makefile tab-sensitive — edit via script with explicit tab, count-asserted anchored replace.
- rc through a pipe is the pipe rc not the command — hygiene-check showed make Error 1 with rc=0; read the TEXT.
- Flat commit messages (no parens/arrows/bang).
- git add by EXPLICIT scope path never git add . — SEAM-2 postmortem untracked file is foreign, stays out.

## Standing operator action
Push the sows trunk — hygiene revs 1-6 await origin. last_head_sow_repo pending clears on push.

## Resume pointer (ONE LINE)
chore/repo-hygiene at b7c8c589; Stages 1-2 plus arch-check SHIPPED and green; NEXT = mypy config-fix (RULING-1 prove-it-runs py.typed OUT) then Stage-3 batched-by-class; collection blocker QuackToolLifecycleMixin; hygiene RULING-2 recon+file-before-edit; DoD make verify green from FRESH checkout. last_head_work_repo b7c8c589.
