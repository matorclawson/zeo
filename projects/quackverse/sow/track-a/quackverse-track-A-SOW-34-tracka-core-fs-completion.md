---
sow: quackverse-track-A
n: 34
predecessor: quackverse-track-A-SOW-33-tracka-core-fs-completion.md
legacy_name: SOW-TrackA-core-fs-completion-Rev12.md
project: quackverse
corpus: org
rev: 12
created: 2026-07-09
updated: 2026-07-11
supersedes: 11
status: SUPERSEDED  # SUPERSEDED-BY SOW-TrackA-core-fs-completion-Rev13.md (2026-07-11)
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs
branch: feat/core-fs-completion
last_host: riverar
last_head_work_repo: 901c4905
last_head_sow_repo: 56c3006
ledger:
  - claim: r1-step1-success-branch-normalize
    state: SHIPPED
    commit: 0cbf8d00
    check: "cd quack-core/src && mypy --strict -m quack_core.core.fs.normalize → 'Success' (A-RATIFY-v2); diff a0797158..0cbf8d00 = 2 deletions, 0 new errors"
  - claim: r1-itemb-data-unwrap-narrowed
    state: SHIPPED
    commit: 0d942f4b
    check: "4-part gate: behavioral both dirs (DataResult(ok=True,data='/tmp/x') coerces; class X:data no ok raises TypeError); mypy --strict normalize → 'Success'; ruff 13 (diff adds 0); whole-pkg mypy still 41"
  - claim: r1-itema-paths-success-reads-migrated
    state: SHIPPED
    commit: 901c4905
    check: "17 fs-result .success→.ok reads in paths/_internal utils.py(9)+resolver.py(8); all bind to standalone.normalize_path→PathResult / join_path→DataResult (both OperationResult subclasses, .ok exists, verified via inspect return-annotation A4-itema-diag); DIFF-CLEAN proven by stash baseline: mypy 8→8 + ruff 15→15 (0 new); PathInfo/Result(success=) constructions untouched; context.py untouched; diff purely .success→.ok"
  - claim: result-contract-universalized-R1
    state: PROGRESS
    commit: pending
    check: "UMBRELLA. (a) DONE 901c4905. (b) DONE 0d942f4b. (c) OperationResult:49 + protocols.py:31 success removed together, callers-first [remaining; owns results.py:47 prop-decorator]. Callers now off .success: normalize (0cbf8d00) + paths/_internal (901c4905). REMOVE-HASDATA-TYPE deferred to C-linter coordination (Master)."
  - claim: baseline-debt-classified
    state: FINDING
    commit: f547bc2
    check: "mypy --strict -p quack_core.core.fs → 'Found 41' (A-DEBT-CONFIRM). 18 non-rewritten = 17 style + 2 prop-decorator; 0 behavior-class; ROUTE EMPTY. Cleanup: 17 style + results.py:195; results.py:47 rides item (c)."
  - claim: pathresult-data-caller-bug
    state: FINDING
    commit: 901c4905
    check: "mypy --strict paths/_internal/utils.py → 8x 'PathResult has no attribute data' (lines 51,52,79,80,137,138,180,183). standalone.normalize_path returns PathResult (has .path, NOT .data); caller reads .data. Pre-existing latent bug surfaced by item (a). §STEP-6 stranded-caller (I own the service surface). FIX in stranded-callers-forward: caller reads .path OR normalize_path returns DataResult — own commit, NOT folded into item (a)."
  - claim: stranded-callers-forward
    state: DRAFT
    commit: pending
    check: "./.venv/bin/python -c 'from quack_core.integrations.llms import create_integration as c; assert c().initialize().success is True' → exit 0 (baseline False: standalone missing coerce_path; standalone.py:116 missing FileSystemService.get_path_info; PLUS the PathResult.data caller bug above — all service-surface stranded callers I own); fix routes through FileSystemService per §STEP-6-COERCE, NO facade re-widen"
  - claim: allowed-roots-sandbox-R2
    state: DRAFT
    commit: pending
    check: "pytest tests/test_fs/test_suite.py -k 'test_path_escape_with_dotdot_blocked or test_absolute_path_outside_basedir_blocked or test_absolute_path_allowed_with_unsafe_flag' → green; §SANDBOX-SCOPE MINIMAL per-instance roots-LIST (single base_dir base.py:33), is_relative_to any root, delete allow_absolute"
  - claim: is-file-locked-resolved-R3
    state: SHIPPED
    commit: "n/a — R-3-A KEEP, no code change"
    check: "rg -n '_is_file_locked' quack-core/src/quack_core/core/fs/service/utility_operations.py → line 335 present (live caller ⇒ KEEP; if empty R-3 reopens)"
  - claim: paths-own-success-mixed-surface
    state: FINDING
    commit: 901c4905
    check: "after item (a): paths/_internal reads fs-results via .ok, but core/paths OWN results (PathInfo models.py:138, PathResult/ContextResult api/public/results.py) still use .success. Correct end-state per §PATHS-SCOPE (do NOT restructure sibling). TRACKED debt for a future core/paths charter — route, NOT Track-A."
  - claim: service-contract-documented
    state: DRAFT
    commit: pending
    check: "test -f quack-core/src/quack_core/core/fs/SERVICE-CONTRACT.md AND grep -q 'never raises' it → contract WRITTEN"
---
# SOW — Track A: core/fs Completion (Rev 12 — item (a) SHIPPED; R-1 caller migration complete; two findings surfaced + tracked)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-11 · **Status:** `PROGRESS` (R-1 items a+b done + step-1; only item (c) sequenced-removal + cleanup commit remain for R-1; two findings tracked, neither folded in)

> **30-second orient.** Item (a) SHIPPED `901c4905` — 17 fs-result `.success`→`.ok` reads in `paths/_internal`, DIFF-CLEAN proven by stash baseline (mypy 8→8, ruff 15→15, zero new). All bound to `standalone` returns (`PathResult`/`DataResult`, both expose `.ok` — verified via return-annotation, not variable name). R-1's caller migration is now complete (a+b+step-1); only item (c) sequenced `success` removal + the cleanup commit remain. The migration surfaced TWO findings, both tracked not folded: a real `PathResult.data` caller bug (§STEP-6, mine) and the paths'-own-`.success` mixed surface (route to a paths charter).

## What changed from Rev 11
- **R-1 item (a) SHIPPED `901c4905`** — 17-read per-read anchored migration. New ledger claim `r1-itema-paths-success-reads-migrated`.
- **§PATHS-SCOPE fully resolved on bytes:** `paths/_internal/utils.py`+`resolver.py` reads are all `core/fs`-origin (migrate, done); `core/paths/service.py`'s own `PathResult`/`ContextResult(success=)` are paths'-own (route); `context.py` untouched (§R-3-PATHS frozen).
- **Two FINDINGS added, both surfaced BY item (a)'s type check, neither folded into item (a):**
  - `pathresult-data-caller-bug` (§STEP-6, mine) — 8 pre-existing `PathResult has no attribute data`.
  - `paths-own-success-mixed-surface` (route) — paths' own results still `.success`; correct end-state, tracked debt.

## Item (a) as-built (901c4905) — and the origin-binding lesson
The migration bound each `.success` read to its object's ASSIGNMENT (not variable name): all 17 come from `standalone.normalize_path`/`join_path`, whose return annotations are `PathResult` and `DataResult[str]` — both `OperationResult` subclasses exposing `.ok`. **The key discipline: proving "assigned from `standalone.X()`" proves the call, not the return contract — I verified the return TYPE exposes `.ok` via `inspect` before trusting the migration.** `.success`+`.data` is a shape shared by `core/fs` results AND paths' own `PathInfo`, so name-matching would have corrupted the 3 `PathInfo(success=)` constructions — the anchored per-read edit with a construction-count abort prevented that.

## The two findings (byte-grounded, tracked)
**F-α `pathresult-data-caller-bug` (§STEP-6, MINE).** `utils.py` reads `res.data` where `res = standalone.normalize_path(...)` returns a `PathResult` — which has `.path`, NOT `.data` (8 mypy `attr-defined`, lines 51-183). Pre-existing latent bug: the caller reads the wrong field of my result contract. It "worked" only because the pre-migration path or the `except` fallback masked it. **Fix in `stranded-callers-forward` as its own commit:** either the caller reads `.path`, or `normalize_path` returns a `DataResult`. A design decision about `standalone`'s return contract — my service surface, my call, but NOT item (a)'s concern. NOT folded in.

**F-β `paths-own-success-mixed-surface` (ROUTE).** Post-item-(a), `core/paths` is mixed: `_internal` reads fs-results via `.ok`, its own `PathInfo`/`PathResult`/`ContextResult` still use `.success`. This is the CORRECT end-state under §PATHS-SCOPE (I don't restructure the sibling's contract). Tracked as debt for a future `core/paths` charter — route, not Track-A. Flagged so finish-forward doesn't leave it silently.

## Remaining R-1 + queued work (never-stop; gated by nothing)
- **item (c)** — sequenced `success` removal: `OperationResult:49` computed-property + `protocols.py:31 BaseResult.success` together, callers-first (all core/fs callers now off `.success`: normalize 0cbf8d00, paths/_internal 901c4905; external-BaseResult-impl grep was empty). Owns `results.py:47` prop-decorator under DIFF-CLEAN. This COMPLETES R-1.
- **type-debt cleanup commit** — 17 style + `results.py:195` prop-decorator, one concern.
- **§STEP-6** — the coerce_path stranded caller + standalone.py:116 get_path_info + F-α PathResult.data, forward through FileSystemService, no re-widen.
- **§SANDBOX build** (minimal roots-LIST), **§OPS narrowings** (bare except → specific). Each DIFF-CLEAN.

## Directive / Done / Merge / Scope
Directive unchanged. Done when every claim SHIPPED with commit + DIFF-CLEAN check. APPLY ≠ COMMIT; one concern per commit; whole-subsystem-green = Master's merge gate; never push without Master. Scope: core/fs + stranded callers; paths reads-of-fs migrated (done), paths-own routed (F-β); ROUTE-to-cleanup bucket empty.

## Doctrine-drift log (for DOCS-SORT)
- **§ORIGIN-BIND (new):** a `.field` migration must bind each read to its object's RETURN TYPE (via assignment RHS + the callee's return annotation), not the variable name — a shape shared by two hierarchies (`.success`+`.data` on both `core/fs` results and paths' `PathInfo`) makes name-matching silently corrupt the wrong one. Proving the call site is not proving the contract.
- **§STASH-BASELINE (new):** to prove a diff is DIFF-CLEAN when the file carries pre-existing errors, compare tool count WITH edit vs the committed version (`git stash`) — the delta is what's yours; the absolute count is not a verdict (item (a): 8/8 mypy, 15/15 ruff = 0 new, committed clean atop pre-existing debt).
- **§SOW-COMMIT · §SHARED-MAIN · §COMMIT-MSG-HAZARD · F11 §INTERP-ANCHOR · F12 §DATA-UNWRAP-SHAPE · F8 §EMPTY-RANGE · F7 §GATE-BAR · §ENUM(F3) · §GATE-SCOPE(F6)** — carried.

## Resume pointer
Worktree `quackverse-fs`, branch `feat/core-fs-completion`, HEAD `901c4905` (local, unpushed). SHIPPED: r1-step1 (0cbf8d00), r1-itemb (0d942f4b), r1-itema (901c4905), is-file-locked-R3 (KEEP). FINDING: baseline-debt (f547bc2), pathresult-data-caller-bug (§STEP-6 mine), paths-own-success-mixed (route). No open ruling. **NEXT:** item (c) sequenced success removal [COMPLETES R-1] → type-debt cleanup commit → §STEP-6 (coerce_path + get_path_info + PathResult.data) → §SANDBOX build → §OPS narrowings. Each DIFF-CLEAN, one concern, prove via stash-baseline, report SHA + gate. Interpreter ABSOLUTE `$WT/.venv/bin/*`, tool summary line as proof-of-run. SOWs: commit myself, Track-A path only. last_head_sow_repo 56c3006.
