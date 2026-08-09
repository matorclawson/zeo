---
sow: quackverse-track-A
n: 35
predecessor: quackverse-track-A-SOW-34-tracka-core-fs-completion.md
legacy_name: SOW-TrackA-core-fs-completion-Rev13.md
project: quackverse
corpus: org
rev: 13
created: 2026-07-09
updated: 2026-07-11
supersedes: 12
status: SUPERSEDED  # SUPERSEDED-BY SOW-TrackA-core-fs-completion-Rev14.md (2026-07-11)
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs
branch: feat/core-fs-completion
last_host: riverar
last_head_work_repo: 93495e11
last_head_sow_repo: fd8371f
ledger:
  - claim: result-contract-universalized-R1
    state: SHIPPED
    commit: "93495e11 (final of 4: 0cbf8d00, 0d942f4b, 901c4905, 93495e11)"
    check: "R-1 COMPLETE. ok canonical on every *Result; .success alias removed from OperationResult(:49 property) AND BaseResult(protocols.py) atomically; generic .data unwrap narrowed to ok-gated (DataResult.data kept). ENDPOINT VERIFIED: grep '\\.success\\b' src/quack_core/core/fs/ + core/paths/_internal/ → 0 reads. Behavioral: *Result reports state via .ok, .success raises AttributeError. Each of 4 commits DIFF-CLEAN (stash-baselined, 0 new mypy/ruff). No external BaseResult implementer (grep empty Rev7+Rev12)."
  - claim: r1-step1-success-branch-normalize
    state: SHIPPED
    commit: 0cbf8d00
    check: "mypy --strict -m quack_core.core.fs.normalize → 'Success'; diff a0797158..0cbf8d00 = 2 deletions, 0 new (subsumed by R-1 COMPLETE)"
  - claim: r1-itemb-data-unwrap-narrowed
    state: SHIPPED
    commit: 0d942f4b
    check: "behavioral both dirs + mypy Success + ruff 13 (0 new); .data unwrap ok-gated (subsumed by R-1 COMPLETE)"
  - claim: r1-itema-paths-success-reads-migrated
    state: SHIPPED
    commit: 901c4905
    check: "17 .success→.ok reads, all standalone-origin (PathResult/DataResult expose .ok); stash-baseline 8/8 mypy 15/15 ruff (0 new) (subsumed by R-1 COMPLETE)"
  - claim: r1-itemc-success-alias-removed
    state: SHIPPED
    commit: 93495e11
    check: "remove OperationResult.success property + BaseResult.success field atomically; mypy net -1 (fixed results.py:47 prop-decorator, 0 genuinely-new — comm-diff proved 'NEW' set was line-shift artifacts of pre-existing errors); ruff 30→30 stash-baselined; behavioral .success→AttributeError; 2 files 1 ins 7 del"
  - claim: baseline-debt-classified
    state: FINDING
    commit: f547bc2
    check: "mypy --strict -p quack_core.core.fs → was 41; now 40 after item (c) resolved results.py:47. 17 style + results.py:190(was:195) prop-decorator → cleanup commit. 0 behavior-class. ROUTE EMPTY."
  - claim: pathresult-data-caller-bug
    state: FINDING
    commit: 901c4905
    check: "8x 'PathResult has no attribute data' paths/_internal/utils.py (standalone.normalize_path returns PathResult=.path not .data). §STEP-6 stranded-caller I own; fix in stranded-callers-forward, own commit."
  - claim: stranded-callers-forward
    state: DRAFT
    commit: pending
    check: "3 stranded callers of MY service surface: (1) integrations/core/base.py coerce_path via missing standalone symbol; (2) standalone.py:116 missing FileSystemService.get_path_info; (3) PathResult.data caller bug ×8. Fix forward through FileSystemService per §STEP-6-COERCE, NO facade re-widen. Check: create_integration().initialize().ok is True + runner run_on_file writes output + 0 Traceback"
  - claim: allowed-roots-sandbox-R2
    state: DRAFT
    commit: pending
    check: "pytest tests/test_fs/test_suite.py -k 'test_path_escape_with_dotdot_blocked or test_absolute_path_outside_basedir_blocked or test_absolute_path_allowed_with_unsafe_flag' → green; §SANDBOX-SCOPE MINIMAL per-instance roots-LIST (single base_dir base.py:33), is_relative_to any root, delete allow_absolute"
  - claim: is-file-locked-resolved-R3
    state: SHIPPED
    commit: "n/a — R-3-A KEEP, no code change"
    check: "rg -n '_is_file_locked' quack-core/src/quack_core/core/fs/service/utility_operations.py → line 335 present (KEEP; if empty R-3 reopens)"
  - claim: paths-own-success-mixed-surface
    state: FINDING
    commit: 901c4905
    check: "paths/_internal reads fs via .ok; core/paths OWN results (PathInfo/PathResult/ContextResult) still .success. Correct per §PATHS-SCOPE. TRACKED for a future core/paths charter — route, not Track-A."
  - claim: type-debt-cleanup
    state: DRAFT
    commit: pending
    check: "one commit clears core/fs non-rewritten style debt: 17 (10 no-untyped-def + 7 type-arg) + results.py:190 prop-decorator (PathResult.is_relative). DIFF-CLEAN, one concern. NOT smuggled into behavior commits."
  - claim: service-contract-documented
    state: DRAFT
    commit: pending
    check: "test -f quack-core/src/quack_core/core/fs/SERVICE-CONTRACT.md AND grep -q 'never raises' it → contract WRITTEN"
---
# SOW — Track A: core/fs Completion (Rev 13 — R-1 COMPLETE: result contract universalized across 4 DIFF-CLEAN commits)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-11 · **Status:** `PROGRESS` (R-1 done; remaining: §STEP-6 stranded callers, §SANDBOX R-2 build, type-debt cleanup, service-contract doc)

> **30-second orient.** R-1 is COMPLETE — the result contract is `ok`-canonical everywhere, generic `.data` unwrap narrowed, `.success` alias removed model-and-protocol, every caller forward. Four DIFF-CLEAN commits: `0cbf8d00` (branch), `0d942f4b` (narrow), `901c4905` (paths reads), `93495e11` (alias removal). Endpoint verified: zero `.success` reads survive in core/fs or migrated callers. What remains is NOT R-1: §STEP-6 (3 stranded callers I own), §SANDBOX R-2 (minimal roots-list build), the type-debt cleanup commit, and the service-contract doc.

## What changed from Rev 12
- **R-1 SHIPPED** — `result-contract-universalized-R1` PROGRESS→SHIPPED, commit trail `0cbf8d00→0d942f4b→901c4905→93495e11`, each granular sub-claim also SHIPPED against its SHA.
- **item (c) SHIPPED `93495e11`** — atomic removal of `OperationResult.success` property + `BaseResult.success` field. New claim `r1-itemc-success-alias-removed`.
- **The 41→40 investigation** (banked as a lesson): item (c)'s mypy delta looked like −1-not-−2, which I flagged as a possible new error. `comm`-diff of stash-baseline vs edited proved the entire "NEW" set was **line-number-shift artifacts** — every "new" error had a content-identical twin 5 lines down (my edit deleted a 5-line block). Zero genuinely-new errors; the only true change was `results.py:47` prop-decorator resolved (−1). Prediction arithmetic was wrong; the code was right.

## R-1 as-built — the 4-commit trail
1. `0cbf8d00` — drop redundant `.success` branch in `_extract_path_str` (SEQ step 1).
2. `0d942f4b` — narrow `.data` unwrap: ok-gate so only typed Results coerce, `DataResult.data` kept, generic bag killed (§DATA-UNWRAP-SHAPE NARROW).
3. `901c4905` — migrate 17 fs-result `.success`→`.ok` reads in `paths/_internal` (§PATHS-SCOPE, reads-of-fs in).
4. `93495e11` — remove `success` alias from `OperationResult` + `BaseResult` atomically, callers-first, no external implementer (§R-1-SEQ). Completes R-1.
Every commit DIFF-CLEAN (stash-baselined: 0 new mypy/ruff), one concern, behavioral-proven. `ok` is now the sole success indicator; `.success` raises AttributeError.

## Remaining ledger (NOT R-1; each DIFF-CLEAN, one concern)
- **§STEP-6 stranded-callers-forward** — 3 callers of MY service surface, fixed forward through `FileSystemService`, no facade re-widen: (1) `integrations/core/base.py` coerce_path; (2) `standalone.py:116` missing `get_path_info`; (3) the `PathResult.data` caller bug ×8. This is the next build target.
- **§SANDBOX allowed-roots-sandbox-R2** — build minimal per-instance roots-LIST (single `base_dir` today, `base.py:33`), never `allow_absolute=True`.
- **type-debt-cleanup** — one commit: 17 style + `results.py:190` prop-decorator. ROUTE bucket empty (all stays in core/fs).
- **service-contract-documented** — write the public FileSystemService contract doc.
- **FINDINGS (tracked):** `pathresult-data-caller-bug` (folds into §STEP-6), `paths-own-success-mixed-surface` (route to paths charter), `baseline-debt-classified` (now 40; cleanup clears the 18-minus-1).

## Directive / Done / Merge / Scope
Directive unchanged. Done when every claim SHIPPED with commit + DIFF-CLEAN check. APPLY ≠ COMMIT; one concern per commit; whole-subsystem-green = Master's merge gate; never push without Master. R-1's completion is a milestone, not a merge — merge waits on whole-subsystem-green (Master sequences, depends on the cleanup + §STEP-6 landing).

## Doctrine-drift log (for DOCS-SORT)
- **§LINE-SHIFT-DELTA (new):** when an edit adds/removes lines, a mypy/ruff error-count delta includes line-number-shift artifacts — a "new" error may be a pre-existing one renumbered. Prove genuinely-new via `comm` of sorted stash-baseline vs edited error lists (content-addressed), not the raw count. Paid: item (c)'s 41→40 looked like a possible regression, `comm` proved 0 new.
- **§ORIGIN-BIND · §STASH-BASELINE · §SOW-COMMIT · §SHARED-MAIN · §COMMIT-MSG-HAZARD · F11 §INTERP-ANCHOR · F12 §DATA-UNWRAP-SHAPE · F8 §EMPTY-RANGE · F7 §GATE-BAR · §ENUM(F3) · §GATE-SCOPE(F6)** — carried.

## Resume pointer
Worktree `quackverse-fs`, branch `feat/core-fs-completion`, HEAD `93495e11` (local, unpushed). **R-1 COMPLETE** (4 commits). SHIPPED: R-1 + 4 sub-claims, is-file-locked-R3 (KEEP). FINDING: baseline-debt (40), pathresult-data-caller-bug, paths-own-success-mixed. No open ruling. **NEXT (never-stop):** §STEP-6 stranded-callers-forward (the 3 callers; start with a §4 recon of `integrations/core/base.py` + `standalone.py:116` + the PathResult.data fix) → §SANDBOX R-2 build → type-debt cleanup commit → service-contract doc. Each DIFF-CLEAN, one concern, stash-baseline proof, report SHA. Interpreter ABSOLUTE `$WT/.venv/bin/*`, tool summary line as proof-of-run. SOWs: commit myself, Track-A path only. last_head_sow_repo fd8371f.
