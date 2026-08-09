---
sow: docs-sort
project: governance-layer
rev: 32
n: 32
schema_rev: 11
created: 2026-07-11
updated: 2026-07-11
supersedes: 31
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: fe3242d
last_head_work_repo: 9529b0f
issue_first: true
ledger:
  - claim: implb-n-check
    state: SHIPPED
    commit: sow-lint@9529b0f
    gate: "uv run --group dev python -m pytest"
    check: "uv run --group dev python -m pytest -q → 25 passed; N1-N8 in tests/test_identity.py assert filename-grounded n: (pattern, n==filename, no -RevN, wrong-stream ERROR, collision ERROR, gap WARN) both directions"
  - claim: implb-schema-rev-check
    state: SHIPPED
    commit: sow-lint@9529b0f
    gate: "uv run --group dev python -m pytest"
    check: "uv run --group dev python -m pytest -q → 25 passed; S1-S5 assert era-aware schema_rev (current PASS, stale WARN not fail, ahead ERROR, absent-on-Rev11 WARN, parse (Rev 11)→11)"
  - claim: implb-keystone-additivity
    state: SHIPPED
    commit: sow-lint@9529b0f
    gate: "uv run --group dev python -m pytest"
    check: "uv run --group dev python -m pytest tests/test_keystone.py -q → 6 v0 tests green in ISOLATION (keystone bytes unchanged); K1 confirms the keystone still bites an empty SHIPPED check via lint_file"
---

# DOCS-SORT · SOW-32 · Impl-B SHIPPED — sow-lint v0.2 (n:/schema_rev: identity, era-aware)

**To Master.** Impl-B landed. The design, recon findings (F-1..F-5), and acceptance matrix are in SOW-31; this is the tight ship record binding the claims to the real commit. `check` runs the gate (behavior, not presence — §14/§6a): `uv run --group dev python -m pytest -q → 25 passed` on the operator's sow-lint tree, commit `sow-lint@9529b0f` (4 files, +396/−40).

## What shipped
sow-lint v0.2, additive to the v0 keystone (v0 `974fce4` unchanged in spirit — `extract_frontmatter`/`check_keystone` are byte-identical; their 6 tests pass in isolation). Added: `check_n` (filename-grounded identity), `check_schema_rev` (era-aware staleness against canonical `(Rev N)`), `check_corpus` (collision ERROR / gap WARN over Rev-11 files), severity-aware `lint_file` (2-tuple contract preserved; ERROR fails, WARN does not), CLI canonical auto-discovery + `--claude-md` override + `✗/⚠` rendering.

## The keystone that makes it real (§14)
Three SHIPPED claims, each bound to `sow-lint@9529b0f` with a runnable gate check. The gate is `uv run --group dev python -m pytest` — the `--group dev` provisions the locked pytest (9.1.1); bare `uv run pytest` failed to spawn (dev group not pulled in) on first landing (DS3-IMPLB-LAND-04) and was corrected (DS3-IMPLB-LAND-05). Behavior, not presence: the check RUNS the suite; K1 proves the keystone still fails an empty SHIPPED check through the new aggregation path.

## Era-awareness is the load-bearing property (why this is additive)
The real corpus (recon DS3-RECON-02) carries UPPERCASE filenames vs lowercase `sow:` (F-1), legacy `-RevN` suffixes (F-2), and pre-Rev-11 n-dups (F-3). Strict identity rules fire ONLY on files declaring `n:` (Rev-11 era); legacy gets a WARN-to-backfill, never an ERROR; non-SOW files (the QV-RELAY doc, F-4) SKIP. So v0.2 run over the whole docs-sort dir does not break one legacy file — `schema_rev` grades each SOW against its own era, which is exactly its §13/§14 purpose.

## Verification trail (instrument → verdict)
Scratchpad (instrument): 25 green, keystone-in-isolation green, embedded-file byte-diff clean, SOW-31 self-lints clean. Verdict (ground): `uv run --group dev python -m pytest -q → 25 passed` on the operator's real sow-lint, commit `9529b0f`, clean tree after. The base-drift guard held (HEAD was `974fce4` at landing).

## State + what's owed
- **sow-lint `9529b0f` is committed LOCALLY, UNPUSHED** — awaits Master push clearance (§4).
- Chain now on the two Master items from SOW-31, unchanged: **F-1 canonical-case ruling** (I default case-insensitive-accept; non-blocking) and **SOW-29 Rev-12 ruling**.
- **Push clearance now spans two repos:** sow-lint `9529b0f` (this) + platform `d62f4a06` (Impl-A skill) + the sows SOW-31/32 filings.
- §OWED remaining priority: Rev 12 (on your ruling) · board `--board` (HELD on Sparring) · sow-lint v1 (v0.2's identity/corpus checks are the seed: filename enforcement + git-staleness now exist; v1 adds tier classification, whole-corpus, ast-grep prose) · distiller.

## Resume pointer
Cursor **DS-32 (SHIPPED)**. Impl-B done: sow-lint v0.2 at `sow-lint@9529b0f` (local, unpushed), 25-green on the real gate. SOW-31 (design+findings) and SOW-32 (this) file into sows via the commit block; sows base `fe3242d`. NEXT: Master push clearance across both repos; then next §OWED item is Rev 12 (awaits SOW-29 ruling) or sow-lint v1. Open Master items: SOW-29 Rev-12 ruling; F-1 case ruling; two-repo push clearance.

DS3-SOW-32-IMPLB-SHIPPED-FILE-06
