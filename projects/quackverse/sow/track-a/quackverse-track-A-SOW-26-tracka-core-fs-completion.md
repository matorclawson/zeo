---
sow: quackverse-track-A
n: 26
predecessor: quackverse-track-A-SOW-25-tracka-core-fs-completion.md
legacy_name: SOW-TrackA-core-fs-completion-Rev4.md
project: quackverse
corpus: org
rev: 4
created: 2026-07-09
updated: 2026-07-10
supersedes: 3
status: SUPERSEDED  # SUPERSEDED-BY SOW-TrackA-core-fs-completion-Rev5.md (2026-07-10)
lifecycle: DESIGN-MEMO
issue_first: true
code_repo: "ducktyper-ai/quackverse @ origin/feat/7-quacktools-descriptions — expected base a0797158 (VERIFY live at boot; not yet verified). ALL ledger checks run in the CODE-repo worktree /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs, NOT this sows repo."
ledger:
  - claim: result-contract-universalized-R1
    state: DRAFT
    commit: pending
    check: "python -c 'from quack_core.core.fs.results import ReadResult; r=ReadResult(ok=True, content=\"x\"); assert r.content==\"x\" and not hasattr(r,\"data\")' → exits 0 (behavioral, PRIMARY gate); AND rg -n '\\.data\\b|def success' quack-core/src/quack_core/core/fs/results* → 0 hits on result-model defs (results-module path confirmed at recon)"
  - claim: stranded-callers-forward
    state: DRAFT
    commit: pending
    check: "python -c 'from quack_core.integrations.llms import create_integration as c; assert c().initialize().success' → exits 0 (init no longer dies on coerce_path); AND runner run_on_file on a fixture → exits 0 AND writes output/<stem>.<run_id>.json AND grep -c Traceback on captured stderr → 0"
  - claim: allowed-roots-sandbox-R2
    state: DRAFT
    commit: pending
    check: "pytest <sandbox-contract-test node-id — resolved at recon> → external designated root ACCEPTED, symlink-escape DENIED (raises QuackPathEscapeError), allow_absolute never the escape path → green"
  - claim: is-file-locked-resolved-R3
    state: RULING-REQUESTED
    commit: pending
    check: "none — Master ruling pending (see RULINGS REQUESTED §R-3); check callers first (Chesterton), do NOT blind-delete"
  - claim: service-contract-documented
    state: DRAFT
    commit: pending
    check: "test -f quack-core/src/quack_core/core/fs/SERVICE-CONTRACT.md AND grep -q 'never raises' quack-core/src/quack_core/core/fs/SERVICE-CONTRACT.md → public FileSystemService contract is WRITTEN at the proposed path (not reverse-engineered from bytes)"
---
# SOW — Track A: core/fs Completion (Rev 4)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-10 · **Status:** `DRAFT` (build charter; two open rulings, neither blocks the bulk of the work)

## What changed from Rev 3 (format/hygiene ONLY — engineering directive + R-1/R-2/R-3 UNCHANGED; no live recon has run yet)
1. **lifecycle `DECISION-RECORD` → `DESIGN-MEMO`.** This is a build/plan charter, not a decision record (it *banks* R-1/R-2/R-3 from the Chad-interviews doc rather than deciding them here). `DECISION-RECORD` also fails the sow-authoring skill's `lifecycle` enum — the skill and CLAUDE.md §14 have DIVERGED. `DESIGN-MEMO` is §14-valid. **Master owns which enum is canonical — see RULINGS REQUESTED §ENUM.**
2. **Three ledger checks tightened to narrow RED-if-false commands** (per DOCS-SORT SOW-13 — no soft "verify-full green"): R-1's grep scoped to the *results module* (Rev 3 grepped the whole `core/fs` dir → a legit `.data`/`.success` elsewhere would false-red) with the behavioral python assert promoted to primary gate; sandbox-R2 names concrete behavioral expectations, exact pytest node-id honestly deferred to recon (not fabricated); `service-contract-documented` given a concrete proposed path (Rev 3's `test -f the service-layer contract doc` was not runnable).
3. **Added RULINGS REQUESTED callout** surfacing BOTH open rulings to Master (R-3 `_is_file_locked`, and the lifecycle-enum drift).
4. **New operator discipline folded in (2026-07-10):** every block opens with an explicit `cd <full repo path>` (never assume location); every block closes with a unique **STEP-ID** sentinel so operator + stream always know which relay step we're on. Baked into the boot steps below.

Nothing is SHIPPED; no worktree is booted; all commits `pending`. This is a DRAFT charter awaiting boot.

> ## RULINGS REQUESTED (Master owns both)
> **§R-3 — `_is_file_locked` → False is UNCERTAIN.** Banked R-3 says: check callers first (Chesterton's fence), do NOT blind-delete. Ledger entry `is-file-locked-resolved-R3` is state `RULING-REQUESTED` and blocks ONLY itself; the rest of the charter proceeds. My lean: no live caller data yet (no recon) → recon the call sites, surface them, Master rules keep-stub vs delete. No unilateral delete.
>
> **§ENUM — the `lifecycle` enum has drifted between two canonical sources.** The sow-authoring skill's `lifecycle` enum and CLAUDE.md §14's `lifecycle` enum share only `HANDOVER` and `SELF-CORRECTION`. §14 is the newer, cleaner cut — it separates document-*genre* from work-*state* and bars work-states (`PROGRESS`/`CLOSEOUT`/…) from `lifecycle`, which the skill's enum still carries. **My lean:** §14 is canonical; the skill's `lifecycle` enum is STALE and should be reconciled to §14; I set `lifecycle: DESIGN-MEMO` on that basis. **Ruling needed:** which enum does the linter enforce, so a skill-derived linter doesn't red conformant §14 SOWs? This is a §12/§13 doctrine-drift report, not a work blocker.

## Recon notes — recorded, NOT fixed (§6 circle-of-control; resolve at boot)
- (a) `stranded-callers-forward` asserts `.initialize().success` while R-1 deletes `.success` from core/fs `*Result` models. Confirm at recon that integration results are OUT of R-1's scope (`initialize()` returns an `IntegrationResult`, not an fs `*Result`) so the check stays valid post-migration.
- (b) `code_repo:` is a non-§14 frontmatter field (useful — it disambiguates the check-run repo). Confirm the linter tolerates unknown keys, or move it into prose.
- (c) Verify base short-hash `a0797158` live at boot before any change (§1).

## DoD (graded on this)
The core/fs migration is finished FORWARD — every stranded caller reads the new `ok`+inline contract, the facade is NOT re-widened, the sandbox is allowed-roots (never `allow_absolute=True`), a real `run_on_file` completes end-to-end, and `make verify-full` is green on a clean install. Grading is per-ledger-claim (its specific RED-if-false check), NOT "verify-full green" alone.

## Charter bundle (read in order)
1. CLAUDE.md (prepended, canonical Rev 7). 2. This SOW. 3. BINDING BRIEF: `.../sovereignagents-sows/quackresearch/quack_core-fs-Vision-Invariants-Brief.md` (governing-doc refs to -Rev2 resolve to that file). 4. BANKED RULINGS + EVIDENCE: `.../quackresearch/fs-Refactor-Intent-Chad-Interviews-Rev1.md` (R-1/R-2/R-3 over nine verbatim interviews). 5. `.../quackverse/QuackVerse-Master-Document-Rev2.md` (§14–16). 6. `.../quackresearch/QuackResearch-Act1-Findings-Synthesis-and-Unblock-Path.md`. 7. `.../quackresearch/SOW-QuackResearch-Build-and-Investigation-Rev2-with-Operating-Protocol.md` (PART 0). 8. `.../quackverse/QuackVerse-Execution-Kanban-Rev3.md`.

## Two-desktop rule (CLAUDE.md §9)
One machine at a time (riverar OR rodrivera; operator announces switches). Worktree lives on local disk. On a switch: commit + push at a clean pause, recreate the worktree on the other machine from `origin/feat/core-fs-completion`, continue. Never edit the same branch on both machines at once. (Paths below are the riverar machine; on rodrivera swap the `/Users/riverar` home prefix.)

## §1 BOOT — you do NOT have a worktree until this proves you do (one block per step; each ends with a STEP-ID)
**Message 1 (no block):** echo two lines — `Stream: A/core-fs-completion · SOW: SOW-TrackA-core-fs-completion-Rev4 · DoD: <the one sentence above>`.

**Boot Block 1** (read-only probes, `;`-separated so every probe prints even if `git` errors when not in a repo):
```
export GIT_PAGER=cat PAGER=cat GIT_EDITOR=true; echo "== pwd =="; pwd; echo "== branch =="; git rev-parse --abbrev-ref HEAD 2>&1; echo "== log =="; git log --oneline -3 2>&1; echo "== worktrees =="; git worktree list 2>&1; echo "STEP-ID: A4-BOOT-1 DONE"
```
Then provision — **ONE BLOCK PER STEP, `&&`-anchored, verify each before the next:**
- **Step 1** (create worktree; assert branch + base hash):
  `cd /Users/riverar/repos/profrodai/ducktyper-ai/quackverse && git fetch origin --prune && git worktree add -b feat/core-fs-completion /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs origin/feat/7-quacktools-descriptions && cd /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs && pwd && git rev-parse --abbrev-ref HEAD && git rev-parse --short HEAD && echo "STEP-ID: A4-BOOT-2 DONE"`
  Assert: branch `feat/core-fs-completion`, base short hash `a0797158`. **Any mismatch → STOP, report to Master.**
- **Step 2:** `cd /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs && make env && echo "STEP-ID: A4-BOOT-3 DONE"`
- **Step 3:** `cd /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs && make install-quackcore && echo "STEP-ID: A4-BOOT-4 DONE"`
- **Step 4:** `cd /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs && ./.venv/bin/python -c "import quack_core; print('OK', quack_core.__file__)" && echo "STEP-ID: A4-BOOT-5 DONE"`
- **Step 5 (baseline, record BEFORE any change):** `cd /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs && make verify-full 2>&1 | tail -40; echo "STEP-ID: A4-BOOT-6 DONE"`
  Base is EXPECTED red at integration-init + runner — that is the work. **If unexpectedly GREEN, report to Master.**

## BANKED RULINGS (execute; confirm against live bytes; escalate only on contradiction)
**R-1 result contract:** `ok` canonical on EVERY `*Result`; delete `.success` from models (temp deprecation alias only during migration). Delete the generic `.data` wrapper. Each domain result keeps ONE named field: `FileInfoResult(exists/is_file/is_dir/size)`, `ReadResult(content)`, `WriteResult(bytes_written)`, `FindResult(matches)`, `BoolResult(value)`, `DataResult(value)`, `PathResult(path)`. "Inline" = named field, NOT a `.data` bag, NOT forced-flatten. Grep each type's live shape; a type that contradicts → escalate, don't force.
**R-2 sandbox:** resolve-then-check; accept iff `resolved.is_relative_to(root.resolve())` for ANY allowed root; per-instance roots; allowed-roots LIST (repo base + one external root); **never `allow_absolute=True`.**
**R-3 landmines:** KEEP — `fs/utils` re-export, `paths/_internal/context.py` stub, `expand_user_vars`. DELETE — `_normalize_fs_result`. `_is_file_locked`→False is UNCERTAIN — check callers, do NOT blind-delete, **ASK MASTER** (ledger `RULING-REQUESTED`).

## Directive (finish forward; honor every invariant in the brief)
1. Read `fs/ARCHITECTURE.md` against live bytes; confirm it still matches the branch.
2. Grep every `*Result` type's live shape; move each to the R-1 contract (escalate only on a type that contradicts R-1).
3. Recon the sandbox constructor (per-instance base_dir/roots per R-2); size the sandbox task from bytes.
4. Finish the outward migration: `_internal` (settled — do not revisit) → `_ops` (stop it catching/returning Results; raise; note `exists()`→bool predicates and batch ops may legitimately return values) → `service` (only adapter).
5. Universalize the result contract per R-1; delete `.success`; delete the `_normalize_fs_result` shim.
6. Fix stranded callers FORWARD: `integrations/core/base.py` routes through `FileSystemService` (do NOT re-widen the facade / re-export `coerce_path`; genuine normalizers import the normalize module per D12); `tool_runner.py` + `_build_error_manifest` read `.ok` + inline (this is the fs migration, not packaging).
7. Implement allowed-roots sandbox per R-2 (resolve-then-check; per-instance; safe-by-default; never `allow_absolute=True`).

## Done when
Every ledger claim reaches state `SHIPPED` with a real `commit` + its specific check passing (NOT "verify-full green"). **APPLY ≠ COMMIT** — prove in the worktree, gate green, commit one concern at a time; **never push without Master.**

## Merge
Finish-line stream. On green, Master coordinates `feat/7` → `main`. Do not merge on your own.

## Scope
`core/fs` + its stranded callers ONLY. Record any other wart (§6), fix nothing else. When unsure, preserve the boundary and ASK. Standing ASK-MASTER items: §R-3 `_is_file_locked`, and §ENUM lifecycle-enum drift (both above).
