---
sow: quackverse-track-B
n: 3
predecessor: quackverse-track-B-SOW-2-trackb-forward-fixes.md
legacy_name: SOW-TrackB-forward-fixes-Rev2.md
project: quackverse
corpus: org
rev: 2
created: 2026-07-09
updated: 2026-07-10
supersedes: 1
status: DRAFT
lifecycle: DECISION-RECORD
issue_first: true
code_repo: "ducktyper-ai/quackverse @ origin/feat/7-quacktools-descriptions a0797158 — all ledger checks run in the CODE repo worktree, NOT this sows repo; cross-repo skill ref sovereignagents-platform@6614cb9f"
ledger:
  - claim: gmail-import-forward
    state: DRAFT
    commit: pending
    check: "with [gmail] installed: python -c 'import quack_core.integrations.google.config' → exits 0; rg -n '_normalize_path' quack-core/src/quack_core/integrations/google/config.py → imports from config.loader, NOT config.models"
  - claim: quack-runner-packaged
    state: DRAFT
    commit: pending
    check: "uv pip install -e quack-runner → exits 0; env -u PYTHONPATH python -c 'from quack_runner.workflow import ToolRunner' → exits 0 (imports with NO PYTHONPATH hack)"
---
# SOW — Track B: Forward-Fixes (Rev 2)

What changed from Rev 1: added §14 frontmatter ledger; per DOCS-SORT relay (SOW-13) each check is a RED-if-false command (the import runs / the install succeeds hack-free), not a soft restatement. Prose body unchanged. Authored against CLAUDE.md Rev7 §14 (platform sow-authoring skill in the platform repo @ 6614cb9f, not here; §14-the-section sufficient).
Stream: B · Kind: build (small) · Parallelized: independent of A and C.
DoD: the Gmail stale import is fixed forward (imports from config.loader), and quack-runner installs as a real package (no PYTHONPATH hack) — with NOTHING else touched.

## Charter bundle
1. CLAUDE.md (prepended, Rev7). 2. This SOW. 3. $HOME/repos/profrodai/sovereignagents/sovereignagents-sows/quackresearch/QuackResearch-Act1-Findings-Synthesis-and-Unblock-Path.md (Blockers 2 and 3). 4. .../quackverse/QuackVerse-Master-Document-Rev2.md. 5. .../quackresearch/SOW-QuackResearch-Build-and-Investigation-Rev2-with-Operating-Protocol.md (PART 0). 6. .../quackverse/QuackVerse-Execution-Kanban-Rev3.md.

## Two-desktop rule (CLAUDE.md section 9)
One machine at a time (riverar OR rodrivera; operator announces switches). If the operator switches mid-stream, commit + push at a clean pause, recreate your worktree on the other machine from origin/feat/forward-fixes, then continue. Never edit the same branch on both machines at once.

## Section 1 BOOT (provision your own worktree — one block per step)
Message 1 (no block): "Stream: B/forward-fixes · SOW: SOW-TrackB-forward-fixes-Rev2 · DoD: <one sentence above>".
Boot Block 1: read-only probes (pwd; branch; git worktree list), semicolon-separated.
  Step 1: cd $HOME/repos/profrodai/ducktyper-ai/quackverse && git fetch origin --prune && git worktree add -b feat/forward-fixes $HOME/repos/profrodai/ducktyper-ai/quackverse-fixes origin/feat/7-quacktools-descriptions && cd $HOME/repos/profrodai/ducktyper-ai/quackverse-fixes && pwd && git rev-parse --abbrev-ref HEAD && git rev-parse --short HEAD
    Assert: branch feat/forward-fixes, short hash a0797158.
  Step 2: cd $HOME/repos/profrodai/ducktyper-ai/quackverse-fixes && make env
  Step 3: cd $HOME/repos/profrodai/ducktyper-ai/quackverse-fixes && make install-quackcore

## Directive — TWO items only
Item 1 — Gmail one-line import (independent; do anytime). In quack-core/src/quack_core/integrations/google/config.py:23, change the import so _normalize_path comes from quack_core.config.loader, not quack_core.config.models. The call site (:337, single positional arg) already matches loader._normalize_path(value, base_dir="./"). Use an anchored, count-checked edit (match the exact import line, assert it appears exactly once). Verify: install the gmail extra and confirm python -c "import quack_core.integrations.google.config" succeeds.
Item 2 — quack-runner packaging (independent). quack-runner/ has no pyproject.toml. Author one declaring a dependency on the first-party quack_core (grep quack-core/pyproject.toml first for the exact distribution name + version and the sanctioned local-dep form used elsewhere in the monorepo; do not guess). Verify: uv pip install -e quack-runner succeeds and python -c "from quack_runner.workflow import ToolRunner" imports with NO PYTHONPATH hack.

## Explicitly NOT in scope
- The runner's .success/.data FS-contract fix is Track A's (it is the fs migration, not packaging). Do NOT touch tool_runner.py's FS reads.
- llms/service/integration.py — inert dead code; leave it.
- Any NEW third-party dependency -> STOP, section 8 checkpoint to Master (name + registry + downloads) before install. A first-party quack_core dep is fine.

## Done when
Both ledger claims reach state SHIPPED with a real commit + their RED-if-false checks passing. APPLY != COMMIT; one concern per commit; no push without Master. Record any other wart; fix nothing else.
