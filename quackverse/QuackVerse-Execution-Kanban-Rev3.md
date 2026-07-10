# QuackVerse — Execution Kanban (Rev 3)

Created: 2026-07-09 · Last-updated: 2026-07-09 · Status: ACTIVE
Supersedes: QuackVerse-Execution-Kanban.md (Rev 1). Rev 2 was drafted but never landed (a broken heredoc paste wrote nothing); the live board goes Rev 1 -> Rev 3.

## What changed from Rev 1
1. Track D (first HUD by hand) is DONE — comic buffer is 1. Off the active board.
2. Base corrected and CERTIFIED (2026-07-09): live base is feat/7-quacktools-descriptions @ a0797158 (local == origin, 0/0). That is c445ee0f + one commit: the verify-full doctrine gate. All three streams cut from origin/feat/7 @ a0797158.
3. The gate commit: the uncommitted 563-line Makefile rewrite (from the feat/9 make-setup-work effort) was operator-confirmed and committed to feat/7 as a0797158. It defines verify, verify-full, hygiene-check, format-check, and fixes the doubled-test-run + api coverage path. Every stream's gate is now this Makefile.
4. Track A absorbs the runner fs-contract fix (tool_runner.py + _build_error_manifest) — stranded fs callers per the fs brief's acceptance bar. Removes the shared-file collision with Track B.
5. Track A ruling gate: stream A must recon EVERY *Result type's live shape and get a Master ruling on whether content-bearing results (ReadResult/DataResult) keep an inline payload BEFORE deleting .data. Only FileInfoResult was proven inline (Lane 4).
6. Track C's .success/.data linter ships NON-BLOCKING (report / expected-known-broken) until Track A lands, then flips to hard-fail. Directional/import + hygiene linters go hard immediately.
7. Merge sequencing: feat/7 -> main is Track A's FINISH LINE, not a precondition.
8. fs-brief ruling: stream A's binding brief is .../quackresearch/quack_core-fs-Vision-Invariants-Brief.md (the un-suffixed file that EXISTS); governing-doc references to -Rev2 resolve to it.
9. Two-desktop model: work alternates between riverar and rodrivera desktops, ONE at a time, operator announces each switch. All paths are $HOME-relative. Hand-off = push then pull at a committed pause, never simultaneous (CLAUDE.md section 9).
10. Remote note: push printed a "repository moved" redirect to git@github.com:ducktyper-ai/quackverse.git. Redirects are not guarantees — a stream should update origin to the canonical ducktyper-ai/quackverse URL when convenient.

## The board (3 streams, parallel)
TRACK C: Tier-1 Linters      (cheap; guards A)                  1 Claude · independent
TRACK A: core/fs Completion  (load-bearing repair)             1 Claude · SINGLE coherent work — NOT parallelized
TRACK B: Forward-Fixes       (two tiny, both fs-independent)    1 Claude · independent
   -> all three gate-green -> feat/7 -> main (rebase, --no-ff, certified twice, Master clearance) = FINISH LINE
   -> main green + integrations initialize() works + ANTHROPIC_API_KEY -> QuackResearch Act 2 (later; ~1-2 Claudes)

## Base, branches, worktrees (CERTIFIED)
- Repo: $HOME/repos/profrodai/ducktyper-ai/quackverse (path is $HOME-relative; works on both desktops).
- Base start-point: origin/feat/7-quacktools-descriptions @ a0797158 — fetch, then git worktree add -b <branch> <path> origin/feat/7-quacktools-descriptions.
- Stream A: branch feat/core-fs-completion, worktree $HOME/repos/profrodai/ducktyper-ai/quackverse-fs
- Stream B: branch feat/forward-fixes, worktree $HOME/repos/profrodai/ducktyper-ai/quackverse-fixes
- Stream C: branch feat/tier1-linters, worktree $HOME/repos/profrodai/ducktyper-ai/quackverse-linters

## Charter bundle per stream (CLAUDE.md prepended automatically)
Base for all: Master Doc Rev 2 + SOW Rev 2 PART 0 + this Kanban Rev 3 + the stream's own SOW.
- A: + fs brief (.../quackresearch/quack_core-fs-Vision-Invariants-Brief.md) + Act 1 Findings Synthesis.
- C: + QuackVerse-Custom-Linter-Strategy.md.
- B: + Act 1 Findings Synthesis (Blockers 2 and 3).

## Parallel operator/Master actions (NOT streams)
- Dispatch Questions-for-Chad-fs-Refactor-Intent.md — de-risks Track A's ruling gate; not a hard block.
- Provision ANTHROPIC_API_KEY via .env — precondition for QuackResearch Act 2's first real completion; OFF the critical path.

## Merge and gating
- A + B + C run in parallel off origin/feat/7 @ a0797158.
- Integration merge order: A -> B -> C (land A, rebase B/C onto it). Master clears each; gate green + certified twice.
- Prune discipline (operator rule: keep only active): feat/9-make-setup-work and lane2-recon branches are NOT pruned yet — only after feat/7 rebases+merges to main do we prune spent branches/worktrees.
- feat/7 -> main after all three green = finish line -> main becomes certified base -> then prune.
- QuackResearch Act 2 gated on main green + integrations initialize() works + ANTHROPIC_API_KEY.

## Standing rules
CLAUDE.md governs — grep-first/live-bytes; APPLY != COMMIT; finish-forward; one-step-per-block; record warts, fix only your scope; escalate never silently skip; new deps are a section 8 checkpoint.
