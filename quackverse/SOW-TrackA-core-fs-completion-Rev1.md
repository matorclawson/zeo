# SOW — Track A: core/fs Completion (Rev 1)

Created: 2026-07-09 · Last-updated: 2026-07-09 · Status: SUPERSEDED-BY SOW-TrackA-core-fs-completion-Rev2.md
Stream: A · Kind: build (refactor) · Parallelized: NO — single coherent work.
DoD (graded on this): the core/fs migration is finished FORWARD — every stranded caller reads the new ok+inline contract, the facade is not re-widened, the sandbox is allowed-roots, a real run_on_file completes end-to-end, and make verify-full is green on a clean install.

## Charter bundle (read in order)
1. CLAUDE.md (prepended). 2. This SOW. 3. BINDING BRIEF: $HOME/repos/profrodai/sovereignagents/sovereignagents-sows/quackresearch/quack_core-fs-Vision-Invariants-Brief.md (governing-doc references to -Rev2 resolve to THIS file). 4. .../quackverse/QuackVerse-Master-Document-Rev2.md (sections 14-16). 5. .../quackresearch/QuackResearch-Act1-Findings-Synthesis-and-Unblock-Path.md. 6. .../quackresearch/SOW-QuackResearch-Build-and-Investigation-Rev2-with-Operating-Protocol.md (PART 0). 7. .../quackverse/QuackVerse-Execution-Kanban-Rev3.md.

## Two-desktop rule (CLAUDE.md section 9)
Work happens on one machine at a time (riverar OR rodrivera; operator announces switches). Your worktree lives on local disk, so if the operator switches machines mid-stream you commit + push at a clean pause, then recreate your worktree on the other machine from origin/feat/core-fs-completion before continuing. Never edit the same branch on both machines simultaneously.

## Section 1 BOOT (mandatory — you do NOT have a worktree until this proves you do)
Message 1 (no block): echo two lines — "Stream: A/core-fs-completion · SOW: SOW-TrackA-core-fs-completion-Rev1 · DoD: <the one sentence above>".
Boot Block 1 (read-only probes, semicolon-separated per CLAUDE.md section 1):
  export GIT_PAGER=cat PAGER=cat; echo "pwd"; pwd; echo "branch"; git rev-parse --abbrev-ref HEAD 2>&1; echo "worktrees"; git worktree list 2>&1
Then provision your worktree — ONE BLOCK PER STEP, verify each before the next:
  Step 1: cd $HOME/repos/profrodai/ducktyper-ai/quackverse && git fetch origin --prune && git worktree add -b feat/core-fs-completion $HOME/repos/profrodai/ducktyper-ai/quackverse-fs origin/feat/7-quacktools-descriptions && cd $HOME/repos/profrodai/ducktyper-ai/quackverse-fs && pwd && git rev-parse --abbrev-ref HEAD && git rev-parse --short HEAD
    Assert: branch feat/core-fs-completion, short hash a0797158. Any mismatch -> STOP, report to Master.
  Step 2: cd $HOME/repos/profrodai/ducktyper-ai/quackverse-fs && make env
  Step 3: cd $HOME/repos/profrodai/ducktyper-ai/quackverse-fs && make install-quackcore
  Step 4: cd $HOME/repos/profrodai/ducktyper-ai/quackverse-fs && ./.venv/bin/python -c "import quack_core; print('OK', quack_core.__file__)"
  Step 5 (baseline, record BEFORE any change): cd $HOME/repos/profrodai/ducktyper-ai/quackverse-fs && make verify-full 2>&1 | tail -40
    This base is EXPECTED red at integration init + runner; that is the work. If unexpectedly GREEN, report to Master (the merge-first question reopens).

## Directive (finish forward; honor every invariant in the brief)
1. Read fs/ARCHITECTURE.md against live bytes; confirm it still matches the branch before trusting it.
2. RULING GATE (before deleting anything): grep EVERY *Result type's current live shape (ReadResult, WriteResult, FindResult, DataResult, PathResult, BoolResult, OperationResult, FileInfoResult). Report the shapes to Master and get a ruling: do content-bearing results keep an inline payload field, or converge to bare ok? Do NOT strip .data from ReadResult/DataResult on assumption — that could break file-content reads. Only FileInfoResult was proven inline (Lane 4).
3. Recon the sandbox constructor: does FileSystemService.__init__ already take a per-instance base_dir/roots? (Chad-confirmed direction: per-instance + allowed-roots.) Size the sandbox task from bytes.
4. Finish the outward migration: _internal (settled — do not revisit) -> _ops (stop it catching/returning Results; raise instead) -> service (the only adapter).
5. Universalize the result contract per the step-2 ruling; delete .success; delete the _normalize_fs_result shim (do not add more like it).
6. Fix stranded callers FORWARD: integrations/core/base.py routes through FileSystemService (do NOT re-widen the facade / re-export coerce_path); tool_runner.py + _build_error_manifest read .ok + inline (absorbed from old Track B — this is the fs migration, not packaging).
7. Implement allowed-roots sandbox: resolve-then-check against any allowed root; per-instance; safe-by-default; never allow_absolute=True as the escape.

## Done when
Every acceptance-bar item in the fs brief holds: directionality intact, contract universal (per ruling), callers forward, facade not re-widened, sandbox allowed-roots, a real run_on_file completes end-to-end, make verify-full green on clean install, service contract documented at the service layer. APPLY != COMMIT — prove in the worktree, gate green, then commit one concern at a time; never push without Master.

## Merge
This is the finish-line stream. On green, Master coordinates feat/7 -> main. Do not merge on your own.

## Scope
core/fs + its stranded callers ONLY. Record any other wart; fix nothing else. When unsure, preserve the boundary and ask.
