---
sow: quackverse-track-C
n: 2
predecessor: quackverse-track-C-SOW-1-trackc-tier1-linters.md
legacy_name: SOW-TrackC-tier1-linters-Rev2.md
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
  - claim: directional-import-contracts
    state: DRAFT
    commit: pending
    check: "add a temp file that imports a Tool from a Capability, run make verify-full → FAILS with file:line naming the forbidden import; remove file → passes. Repeat per rule: Integration-not-leaf, Plugin->Tool/Cap, any Tool import, producer->consumer"
  - claim: fs-directionality-linters
    state: DRAFT
    commit: pending
    check: "temp _internal file importing service → make verify-full FAILS file:line; temp _ops file referencing a Result type → FAILS file:line; both clean when removed"
  - claim: hygiene-grep-bans
    state: DRAFT
    commit: pending
    check: "temp production file with inspect.stack() → make verify-full FAILS; with 'sk-' literal / '/Users/' abs path → FAILS; each file:line"
  - claim: success-data-linter-nonblocking
    state: HELD
    commit: pending
    check: "none — HELD on Track A: linter present in REPORT-ONLY mode (does NOT fail the build); flips to hard-fail as A's final step, Master coordinates"
  - claim: passes-clean-on-current-tree
    state: DRAFT
    commit: pending
    check: "make verify-full on untouched a0797158 → the HARD linters pass clean (or flag exactly the known-broken spots as expected, enumerated); no false-positive on the base tree"
---
# SOW — Track C: Tier-1 Linters (Rev 2)

What changed from Rev 1: added §14 frontmatter ledger (the .success/.data linter carried as state HELD — a chosen sequencing wait on Track A, distinct from BLOCKED). Per DOCS-SORT relay (SOW-13) each linter check is proven by CONSTRUCTION — add a file that violates the rule, assert verify-full goes RED with file:line, remove it — not by "verify-full green" (a linter that never fires is green and useless; the check must prove it FIRES). Prose body unchanged. Authored against CLAUDE.md Rev7 §14 (platform skill @ 6614cb9f, not here; §14-the-section sufficient).
Stream: C · Kind: build (linter) · Parallelized: independent; guards A.
DoD: the Tier-1 directional + hygiene linters are wired into make verify-full — HARD on the safe rules (fail with file:line, pass clean on the current tree), and the .success/.data linter present but NON-BLOCKING until Track A lands.

## Charter bundle
1. CLAUDE.md (prepended, Rev7). 2. This SOW. 3. $HOME/repos/profrodai/sovereignagents/sovereignagents-sows/quackverse/QuackVerse-Custom-Linter-Strategy.md. 4. .../quackverse/QuackVerse-Master-Document-Rev2.md (section 8 arrows, PART V-bis). 5. .../quackresearch/SOW-QuackResearch-Build-and-Investigation-Rev2-with-Operating-Protocol.md (PART 0). 6. .../quackverse/QuackVerse-Execution-Kanban-Rev3.md.

## Two-desktop rule (CLAUDE.md section 9)
One machine at a time (riverar OR rodrivera; operator announces switches). If the operator switches mid-stream, commit + push at a clean pause, recreate your worktree on the other machine from origin/feat/tier1-linters, then continue. Never edit the same branch on both machines at once.

## Section 1 BOOT (provision your own worktree — one block per step)
Message 1 (no block): "Stream: C/tier1-linters · SOW: SOW-TrackC-tier1-linters-Rev2 · DoD: <one sentence above>".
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

NON-BLOCKING until Track A lands (ledger state HELD; report / expected-known-broken mode):
- .success / .data on result objects. This linter flags the exact surface Track A is mid-migrating; wiring it HARD now would block A's WIP. Ship it reporting-only; it flips to hard-fail as Track A's final step (Master coordinates the flip).

Tooling: direction/boundary -> import-linter; simple bans -> grep-in-make-target; structural -> ast-grep. Cheapest tool that catches the pattern. Do NOT build a cathedral — Tiers 2-4 grow by need later.

## Done when
Every hard-linter ledger claim reaches SHIPPED with a real commit + a check that proves the linter FIRES (add-violation → RED file:line → remove → clean); the .success/.data linter is present but HELD (report-only). APPLY != COMMIT; no push without Master. Record warts; fix only linter scope.
