---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 11
n: 22
predecessor: quackverse-repo-hygiene-SOW-21-repohygiene-baseline.md
legacy_name: SOW-RepoHygiene-baseline-Rev11.md
schema_rev: 12
created: 2026-07-14
updated: 2026-07-14
supersedes: 10
status: PROGRESS
lifecycle: HANDOVER
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: 0d6dd63
last_head_work_repo: fbdce125
ledger:
  - claim: e501-contracts-area-clean
    state: SHIPPED
    commit: fbdce125
    check: "Contracts area E501 = 0 (was 23). Three commits: 494f93ed result.py (5, byte-proven string splits + docstring wraps), 0fe99365 F-a per-file-ignore for 4 QV-LLM generated banners (config, scoped, exactly-4-dropped nothing over-suppressed), fbdce125 the 14 code fixes across 5 files. Every string split proven byte-identical by AST reconstruction (joined value survives). Per-area (file,rule) set-diff: E501 14->0, no new class (N999/E402/B904 pre-existing untouched). collect-only IDENTICAL each batch. format-check green each commit. Loop proven on result.py first (Shape-1) then scaled."
  - claim: e501-loop-and-fa-pattern-banked
    state: FINDING
    commit: fbdce125
    check: "The Stage-3 E501 hand-fix loop is proven and reusable: (1) live-JSON recon for current line numbers (not stale), (2) classify by reading bytes (string/f-string/docstring/comment/generated-banner), (3) fix by type with AST byte-equality assertion on every string split, (4) ruff format after, (5) (file,rule) set-diff class-gone+nothing-new, (6) collect-only inert, (7) one area per commit, config-ignore separate from code. F-a pattern (per-file-ignore for QV-LLM # exports banners) is Master-pre-ruled for tree-wide reuse without re-asking."
---
# SOW — Repo Hygiene Baseline (Rev 11 — HANDOVER: contracts E501 area CLEAN, checkpoint before integrations)

**Created:** 2026-07-14 · **Last-updated:** 2026-07-14 · **Status:** PROGRESS · **Lifecycle:** HANDOVER · **Supersedes:** Rev 10

> Authored against schema_rev 12. Chosen checkpoint at a clean area boundary (contracts E501 done, all gates green) BEFORE opening the next large bucket (integrations, 137 E501). This is the Rev-6 pattern Master praised: a clean handoff beats pushing a deepening session into 137 fresh findings near a fracture point. Discipline is still holding (this session byte-proved every string split, set-diff clean each batch) — this is a chosen stop at a good boundary, not a degraded one.

## SHIPPED this session (all on chore/repo-hygiene, main UNTOUCHED at d60cafbe)
| Commit | What | Proof |
|---|---|---|
| f1c0f9ea | mypy config package-mode (RULING-1) | mypy -p quack_core runs, 335 errors/60 files (was invocation abort) |
| 29b34eea | py3.10 f-string break fix (render_react_prompting) | AST probe expr-backslash 1->0, collect inert, format green |
| 494f93ed | E501 contracts/result.py (5) | set-diff 5->0, byte-proven splits, collect inert |
| 0fe99365 | E501 F-a config: 4 QV-LLM banner ignores | contracts E501 18->14, exactly-4, nothing over-suppressed |
| fbdce125 | E501 contracts code (14 across 5 files) | set-diff 14->0 no new class, byte-proven, collect inert |

Branch 9 ahead of main. Net: contracts area E501 fully clean (23->0). Overall lint was 2675 at Rev 6; contracts cleared 23 (19 fixed + 4 config-ignored).

## Current 8-stage gate state (unchanged structurally from Rev 6 except as noted)
- 1/8 format-check GREEN
- 2/8 ruff lint: contracts area E501-clean; tree-wide E501 now ~598 (was 612, contracts 14 code cleared); other classes untouched
- 3/8 mypy: config SHIPPED (runs) but SCOPE FORK OPEN (see below) — 335 errors held pending scope ruling
- 4/8 arch-check GREEN
- 5/8 hygiene-check FAIL (6 sites, RULING-2, not yet reached)
- 6/8 secrets GREEN
- 7/8 plugin-boundary GREEN
- 8/8 tests collection-blocked (QuackToolLifecycleMixin, not yet reached)

## OPEN forks awaiting Master (BOTH need the sows trunk pushed so Master reads from origin)
1. **mypy scope fork (Rev 9, RULING-REQUESTED).** B FAILED chesterton (packaging-dependent, tooling-generated banner on 585 files, and -p quack_core resolves WITH the stray file present so it is not the blocker). C DEAD (split run 2 same walk-up abort; examples/ not a package, tests hyphen-pathed). Only non-structural option = A (src-only mypy, narrows scope) OR unverified D (mypy config override for full-scope path-way). REQUEST: ratify A interim + authorize ONE D-recon; route the hyphen-dir-name root to repo-restructure. 335 mypy fixes HELD until ruled.
2. **E501 batch shape + banners (Rev 10) — RULED by Master (Shape-1 + F-a+F-c), already applied this session.** This item is CLOSED; recorded for chain-walkability.

## NEXT (ordered) — resume HERE
1. **E501 integrations area (137 findings — largest src bucket).** Same proven loop. Expect a mix: many pandoc/github string literals + likely QV-LLM banners (apply F-a per-file-ignore, pre-ruled, no re-ask). Recon live-JSON first, classify by bytes, byte-proof every split. Sub-batch by sub-area if 137 is too big for one clean commit (pandoc / github / llms) — one sub-area per commit.
2. E501 remaining areas: core 73, prompt 19 (13 in strategies/core.py already partly touched), adapters 7, tools 4, modules 4, config 3, examples 3, then the big tests bucket 338 (mostly assertion strings — expect many noqa/leave).
3. F-c finding: file to the QV-LLM stamper owner (banner should emit <=88 or own noqa). Route via repo-restructure or tooling charter.
4. Then other Stage-3 classes: ANN* (~1477 tree-wide, the real mass), N999 (per-file-ignore pre-ruled), S-security (recon per-site), B904, C901, F841, 5x F821.
5. Downstream: Stage-4/8 collection blocker (QuackToolLifecycleMixin — recon [5] earlier showed tools/mixins/lifecycle.py EXISTS with banner, so likely not-exported or path-drift, recon by-cause), RULING-2 hygiene 6 sites (recon-then-file-before-edit), Stage-5 fresh-checkout DoD.

## The proven E501 loop (banked for the next Claude / next area)
Recon live-JSON for current lines (never stale numbers) -> classify by READING bytes (string / f-string / docstring / comment / generated-banner) -> fix by type: string-concat split with space-at-seam preserved and AST byte-equality assertion; f-string split keeps `f` on interpolated halves; docstring hanging-indent wrap; hash/URL literal inline `# noqa: E501 <reason>` (only in REAL code, not docstring text where noqa is inert — AST-check the containing node); generated banner -> F-a per-file-ignore config not hand-edit -> ruff format after -> (file,rule) set-diff class-gone+nothing-new -> collect-only inert -> one area/config-concern per commit, config separate from code.

## Env traps (banked, unchanged) + SOW-via-heredoc
cat=bat (sed -n / /bin/cat) · no complex python -c or awk in a paste (nested quotes mangle — script-to-disk via quoted heredoc; paid again this session on an awk docstring-check) · Makefile tab-sensitive · rc-through-a-pipe is the pipe rc · flat commit messages · git add explicit-scope path only · SOWs via pasted heredoc (file-creation tool writes to a separate container not operator disk).

## Resume pointer (ONE LINE)
chore/repo-hygiene at fbdce125; contracts E501 area CLEAN (23->0, 3 commits, proven loop); mypy fork OPEN (Rev 9 A-vs-D, B+C dead) + 335 mypy HELD awaiting Master AND trunk-push; NEXT = E501 integrations 137 (same loop, F-a for banners pre-ruled) then remaining areas then ANN mass; collection blocker + hygiene RULING-2 + fresh-checkout DoD downstream. main UNTOUCHED d60cafbe, branch 9 ahead. last_head_work_repo fbdce125 last_head_sow_repo 0d6dd63.
