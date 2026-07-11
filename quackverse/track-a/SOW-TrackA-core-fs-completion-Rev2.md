# SOW — Track A: core/fs Completion (Rev 2)

Created: 2026-07-09 · Last-updated: 2026-07-09 · Status: SUPERSEDED-BY SOW-TrackA-core-fs-completion-Rev3.md
Supersedes: SOW-TrackA-core-fs-completion-Rev1.md. What changed: the Rev1 "ruling gate" (recon every *Result shape, then ask Master before deleting .data) is now PRE-ANSWERED by nine operator interviews consolidated in quackresearch/fs-Refactor-Intent-Chad-Interviews-Rev1.md. Rulings R-1/R-2/R-3 are banked below; A executes them and confirms against live bytes rather than pausing.
Stream: A · Kind: build (refactor) · Parallelized: NO — single coherent work.
DoD (graded on this): the core/fs migration is finished FORWARD — every stranded caller reads the new ok+inline contract, the facade is not re-widened, the sandbox is allowed-roots, a real run_on_file completes end-to-end, and make verify-full is green on a clean install.

## Charter bundle (read in order)
1. CLAUDE.md (prepended). 2. This SOW. 3. BINDING BRIEF: $HOME/repos/profrodai/sovereignagents/sovereignagents-sows/quackresearch/quack_core-fs-Vision-Invariants-Brief.md (governing-doc references to -Rev2 resolve to THIS file). 4. BANKED RULINGS: $HOME/repos/profrodai/sovereignagents/sovereignagents-sows/quackresearch/fs-Refactor-Intent-Chad-Interviews-Rev1.md (R-1/R-2/R-3 + evidence). 5. .../quackverse/QuackVerse-Master-Document-Rev2.md (sections 14-16). 6. .../quackresearch/QuackResearch-Act1-Findings-Synthesis-and-Unblock-Path.md. 7. .../quackresearch/SOW-QuackResearch-Build-and-Investigation-Rev2-with-Operating-Protocol.md (PART 0). 8. .../quackverse/QuackVerse-Execution-Kanban-Rev3.md.

## Two-desktop rule (CLAUDE.md section 9)
One machine at a time (riverar OR rodrivera; operator announces switches). Your worktree lives on local disk, so if the operator switches machines mid-stream, commit + push at a clean pause, recreate your worktree on the other machine from origin/feat/core-fs-completion, then continue. Never edit the same branch on both machines at once.

## Section 1 BOOT (you do NOT have a worktree until this proves you do)
Message 1 (no block): echo two lines — "Stream: A/core-fs-completion · SOW: SOW-TrackA-core-fs-completion-Rev2 · DoD: <the one sentence above>".
Boot Block 1 (read-only probes, semicolon-separated): export GIT_PAGER=cat PAGER=cat; echo "pwd"; pwd; echo "branch"; git rev-parse --abbrev-ref HEAD 2>&1; echo "worktrees"; git worktree list 2>&1
Then provision — ONE BLOCK PER STEP, verify each:
  Step 1: cd $HOME/repos/profrodai/ducktyper-ai/quackverse && git fetch origin --prune && git worktree add -b feat/core-fs-completion $HOME/repos/profrodai/ducktyper-ai/quackverse-fs origin/feat/7-quacktools-descriptions && cd $HOME/repos/profrodai/ducktyper-ai/quackverse-fs && pwd && git rev-parse --abbrev-ref HEAD && git rev-parse --short HEAD
    Assert: branch feat/core-fs-completion, short hash a0797158. Any mismatch -> STOP, report to Master.
  Step 2: cd $HOME/repos/profrodai/ducktyper-ai/quackverse-fs && make env
  Step 3: cd $HOME/repos/profrodai/ducktyper-ai/quackverse-fs && make install-quackcore
  Step 4: cd $HOME/repos/profrodai/ducktyper-ai/quackverse-fs && ./.venv/bin/python -c "import quack_core; print('OK', quack_core.__file__)"
  Step 5 (baseline, record BEFORE any change): cd $HOME/repos/profrodai/ducktyper-ai/quackverse-fs && make verify-full 2>&1 | tail -40
    Base is EXPECTED red at integration init + runner; that is the work. If unexpectedly GREEN, report to Master.

## BANKED RULINGS (execute; confirm against live bytes; escalate only on contradiction)
R-1 result contract: ok canonical on EVERY *Result; delete .success from models (temp deprecation alias only during migration). Delete the generic .data wrapper. Each domain result keeps ONE named field: FileInfoResult(exists/is_file/is_dir/size), ReadResult(content), WriteResult(bytes_written), FindResult(matches), BoolResult(value), DataResult(value), PathResult(path). "Inline" = named field, NOT a .data bag, NOT forced-flatten. Grep each type's live shape; if a type contradicts, escalate rather than force.
R-2 sandbox: resolve-then-check; accept iff resolved.is_relative_to(root.resolve()) for ANY allowed root; per-instance roots; allowed-roots LIST (repo base + one external root); never allow_absolute=True.
R-3 landmines: KEEP-temp fs/utils re-export, paths/_internal/context.py stub, expand_user_vars. DELETE _normalize_fs_result. _is_file_locked->False is UNCERTAIN — check callers, do NOT blind-delete, ASK MASTER.

## Directive (finish forward; honor every invariant in the brief)
1. Read fs/ARCHITECTURE.md against live bytes; confirm it still matches the branch.
2. Grep every *Result type's live shape and move each to the R-1 contract (escalate only on a type that contradicts R-1).
3. Recon the sandbox constructor (per-instance base_dir/roots per R-2); size the sandbox task from bytes.
4. Finish the outward migration: _internal (settled — do not revisit) -> _ops (stop it catching/returning Results; raise; note exists()->bool predicates and batch ops may legitimately return values) -> service (only adapter).
5. Universalize the result contract per R-1; delete .success; delete the _normalize_fs_result shim.
6. Fix stranded callers FORWARD: integrations/core/base.py routes through FileSystemService (do NOT re-widen the facade / re-export coerce_path; genuine normalizers import the normalize module per D12); tool_runner.py + _build_error_manifest read .ok + inline (this is the fs migration, not packaging).
7. Implement allowed-roots sandbox per R-2 (resolve-then-check; per-instance; safe-by-default; never allow_absolute=True).

## Done when
Every acceptance-bar item in the fs brief holds: directionality intact, contract universal (per R-1), callers forward, facade not re-widened, sandbox allowed-roots (R-2), a real run_on_file completes end-to-end, make verify-full green on clean install, service contract documented at the service layer. APPLY != COMMIT — prove in the worktree, gate green, then commit one concern at a time; never push without Master.

## Merge
Finish-line stream. On green, Master coordinates feat/7 -> main. Do not merge on your own.

## Scope
core/fs + its stranded callers ONLY. Record any other wart; fix nothing else. When unsure, preserve the boundary and ask. The one standing ASK-MASTER: _is_file_locked (R-3).
