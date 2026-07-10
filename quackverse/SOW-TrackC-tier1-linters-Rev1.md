# SOW — Track C: Tier-1 Linters (Rev 1)

Created: 2026-07-09 · Last-updated: 2026-07-09 · Status: SUPERSEDED-BY SOW-TrackC-tier1-linters-Rev2.md
Stream: C · Kind: build (linter) · Parallelized: independent; guards A.
DoD: the Tier-1 directional + hygiene linters are wired into make verify-full — HARD on the safe rules (fail with file:line, pass clean on the current tree), and the .success/.data linter present but NON-BLOCKING until Track A lands.

## Charter bundle
1. CLAUDE.md (prepended). 2. This SOW. 3. $HOME/repos/profrodai/sovereignagents/sovereignagents-sows/quackverse/QuackVerse-Custom-Linter-Strategy.md. 4. .../quackverse/QuackVerse-Master-Document-Rev2.md (section 8 arrows, PART V-bis). 5. .../quackresearch/SOW-QuackResearch-Build-and-Investigation-Rev2-with-Operating-Protocol.md (PART 0). 6. .../quackverse/QuackVerse-Execution-Kanban-Rev3.md.

## Two-desktop rule (CLAUDE.md section 9)
One machine at a time (riverar OR rodrivera; operator announces switches). If the operator switches mid-stream, commit + push at a clean pause, recreate your worktree on the other machine from origin/feat/tier1-linters, then continue. Never edit the same branch on both machines at once.

## Section 1 BOOT (provision your own worktree — one block per step)
Message 1 (no block): "Stream: C/tier1-linters · SOW: SOW-TrackC-tier1-linters-Rev1 · DoD: <one sentence above>".
Boot Block 1: read-only probes, semicolon-separated.
  Step 1: cd $HOME/repos/profrodai/ducktyper-ai/quackverse && git fetch origin --prune && git worktree add -b feat/tier1-linters $HOME/repos/profrodai/ducktyper-ai/quackverse-linters origin/feat/7-quacktools-descriptions && cd $HOME/repos/profrodai/ducktyper-ai/quackverse-linters && pwd && git rev-parse --abbrev-ref HEAD && git rev-parse --short HEAD
    Assert: branch feat/tier1-linters, short hash a0797158.
  Step 2: cd $HOME/repos/profrodai/ducktyper-ai/quackverse-linters && make env
  Step 3: cd $HOME/repos/profrodai/ducktyper-ai/quackverse-linters && make install-quackcore
  Step 4 (recon the template): cd $HOME/repos/profrodai/ducktyper-ai/quackverse-linters && grep -rn "hygiene-check" Makefile ; then read the hygiene-check recipe — it is the working template for every grep-ban you add.

## Directive — Tier-1 ONLY
Dependency checkpoint FIRST: import-linter and ast-grep are NEW deps. Present name + registry link + downloads/age to Master BEFORE any install (section 8). Do not install on your own.

HARD-now (fail the build; encode even where the layer barely exists yet, so it is enforced from the first line of consumer code):
- Directional import contracts via import-linter: Capability does-not-import Tool; Integration is a leaf (no Capability/Tool/Plugin); Plugin does-not-import Tools/Capabilities; nothing imports a Tool; producer packages (quackcore/quackintegrations/quackplugins) do-not-import consumer code.
- fs directionality: _internal does-not-import service; _ops does-not-reference Result types.
- grep-bans (template = hygiene-check): test-detection in production (inspect.stack(), "pytest" in sys.modules); hardcoded secrets/absolute paths (sk-... , /Users/...).

NON-BLOCKING until Track A lands (report / expected-known-broken mode):
- .success / .data on result objects. This linter flags the exact surface Track A is mid-migrating; wiring it HARD now would block A's WIP. Ship it reporting-only; it flips to hard-fail as Track A's final step (Master coordinates the flip).

Tooling: direction/boundary -> import-linter; simple bans -> grep-in-make-target; structural -> ast-grep. Cheapest tool that catches the pattern. Do NOT build a cathedral — Tiers 2-4 grow by need later.

## Done when
make verify-full fails on each HARD forbidden pattern with a clear file:line message and passes clean on the current tree (or flags exactly the known-broken spots as expected); the .success/.data linter is present but non-blocking. APPLY != COMMIT; no push without Master. Record warts; fix only linter scope.
