---
sow: quackverse-track-A
n: 37
predecessor: quackverse-track-A-SOW-36-tracka-core-fs-completion.md
legacy_name: SOW-TrackA-core-fs-completion-Rev15.md
project: quackverse
corpus: org
rev: 15
created: 2026-07-09
updated: 2026-07-11
supersedes: 14
status: SUPERSEDED  # SUPERSEDED-BY SOW-TrackA-core-fs-completion-Rev16.md (2026-07-11)
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs
branch: feat/core-fs-completion
last_host: riverar
last_head_work_repo: c5200f07
last_head_sow_repo: 8a807bc
ledger:
  - claim: result-contract-transitional-R1
    state: SHIPPED
    commit: 2e592af9
    check: "R-1 at Master-ruled TRANSITIONAL state (KEEP-ALIAS). .ok canonical on every *Result; .success restored as documented deprecated computed alias delegating to .ok (2e592af9, restore-forward not revert). core/fs-INTERNAL consumers migrated. Track-A completion gate (F13, correctly scoped): grep '\\.success\\b' src/quack_core/core/fs/ INTERNAL readers → 0. NOT product-wide (the 52-read consumer sweep is Master's migrate-fs-result-consumers-to-ok charter). Behavioral: .ok and .success both delegate; init no longer AttributeErrors."
  - claim: r1-caller-migration-internal
    state: SHIPPED
    commit: "901c4905 (+ 0cbf8d00, 0d942f4b)"
    check: "core/fs + paths/_internal callers migrated .success→.ok / .data-unwrap narrowed; all DIFF-CLEAN, endpoints verified"
  - claim: step6-fix1-coerce-path
    state: SHIPPED
    commit: ce865840
    check: "repoint 11 standalone.coerce_path/_str → normalize module + annotate config_path str|None. RESOLVES the stranded-caller death (standalone has no attribute coerce_path, red since Rev-5 baseline). Behavioral: create_integration().initialize() no longer AttributeErrors, stops cleanly on config-not-found. mypy base.py 23→4; 2 IntegrationResult type-arg revealed-latent routed to cleanup."
  - claim: step6-fix2-get-path-info
    state: SHIPPED
    commit: 871e9b46
    check: "repoint standalone.get_path_info delegate get_service().get_path_info → normalize_path_with_info (real service method, same PathResult). mypy comm: 2 line-116 errors (attr-defined+no-any-return) GONE, 0 new. Behavioral: returns PathResult, no AttributeError."
  - claim: step6-fix3-pathresult-path
    state: SHIPPED
    commit: c5200f07
    check: "8 normalize-origin .data reads → .path (PathResult has .path not .data). Per-READ nearest-assignment bound (res spans both origins via reassignment); join-origin .data KEPT (DataResult payload). Behavioral proof caught a name-based v1 that type-checked green but read None on join sites (DataResult inherits .path); v2 per-read correct. cold mypy Success, ruff 12→12."
  - claim: baseline-debt-classified
    state: FINDING
    commit: f547bc2
    check: "core/fs style debt: 17 (no-untyped-def + type-arg) + results.py prop-decorator(s). PLUS 2 IntegrationResult type-arg (base.py 267,311) revealed by Fix 1. ROUTE EMPTY (all core/fs-internal). → type-debt-cleanup commit."
  - claim: is-file-locked-resolved-R3
    state: SHIPPED
    commit: "n/a — R-3-A KEEP, no code change"
    check: "rg _is_file_locked service/utility_operations.py:335 present (KEEP)"
  - claim: paths-own-success-mixed-surface
    state: FINDING
    commit: 901c4905
    check: "core/paths OWN results (PathInfo/PathResult/ContextResult) keep .success. Correct per §PATHS-SCOPE. Route to a core/paths charter, not Track-A."
  - claim: allowed-roots-sandbox-R2
    state: DRAFT
    commit: pending
    check: "§SANDBOX-SCOPE MINIMAL per-instance roots-LIST (base.py:33 single base_dir), is_relative_to any root, delete allow_absolute; pytest test_suite.py -k 'escape or outside_basedir or unsafe_flag' green"
  - claim: type-debt-cleanup
    state: DRAFT
    commit: pending
    check: "one commit: core/fs 17 style + results.py prop-decorator + base.py 2 IntegrationResult type-arg. DIFF-CLEAN, one concern."
  - claim: service-contract-documented
    state: DRAFT
    commit: pending
    check: "test -f quack-core/src/quack_core/core/fs/SERVICE-CONTRACT.md AND grep 'never raises'"
---
# SOW — Track A: core/fs Completion (Rev 15 — §STEP-6 COMPLETE: all 3 stranded callers fixed; R-1 at ruled transitional state)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-11 · **Status:** `PROGRESS` (§STEP-6 done, R-1 transitional-SHIPPED; remaining: §SANDBOX R-2, type-debt cleanup, service-contract doc)

> **30-second orient.** §STEP-6 COMPLETE — the stranded-caller death (integration init dying on `standalone.coerce_path`, red since Rev-5) is RESOLVED across 3 DIFF-CLEAN commits: Fix 1 `ce865840` (coerce_path repoint + config_path annotation), Fix 2 `871e9b46` (get_path_info→normalize_path_with_info), Fix 3 `c5200f07` (PathResult.data→.path, per-read origin-bound). R-1 sits at Master's ruled KEEP-ALIAS transitional state (`2e592af9`): `.ok` canonical + documented `.success` alias, core/fs-internal consumers migrated. init runs clean (stops on config-not-found, no AttributeError). Remaining Track-A: §SANDBOX R-2, type-debt cleanup, service-contract doc.

## What changed from Rev 14
- **§STEP-6 SHIPPED** (3 commits) — R-1's stranded callers all fixed forward through the service, no facade re-widen.
- **R-1 recovered to transitional-SHIPPED** — after the Rev-14 walk-back, the `.success` alias restore (`2e592af9`) un-broke the 52 readers; R-1 now at the Master-ruled transitional state, re-scoped: Track-A gate = core/fs-internal readers at 0 (F13), product-wide sweep = Master's charter.
- **Fix 3 caught a behaviorally-hidden bug** — a name-based `.data`→`.path` migration type-checked GREEN but read `None` on join_path sites (DataResult inherits PathResult.path); the behavioral value-check caught it, v2 per-read binding fixed it. Richest verification lesson of the arc.

## §STEP-6 as-built (the 3 stranded callers)
1. **Fix 1 `ce865840`** — `integrations/core/base.py` read `coerce_path`/`coerce_path_str` off `standalone` (which stopped exporting them at the facade narrowing) → repointed 11 sites to the public `normalize` module; also annotated `self.config_path: str | None` (resolved 3 latent assignment errors the typed repoint exposed). This is THE original SOW death, resolved. base.py mypy 23→4.
2. **Fix 2 `871e9b46`** — `standalone.get_path_info` delegated to a nonexistent `FileSystemService.get_path_info` → repointed to `normalize_path_with_info` (real method, same PathResult). 2 errors gone, 0 new.
3. **Fix 3 `c5200f07`** — `paths/_internal/utils.py` read `.data` off `normalize_path`'s PathResult (has `.path`, not `.data`) → migrated 8 normalize-origin reads to `.path`, per-READ bound to nearest assignment; join-origin `.data` kept (DataResult payload).

## Verification lessons this arc (for DOCS-SORT — the richest of the session)
- **§GATE-COMPLETENESS (F13, Master-confirmed):** a removal/completion claim gates on a WHOLE-TREE reader audit, never a neighborhood grep. The R-1 walk-back paid for this — I declared SHIPPED on a two-dir grep; ~52 readers across 20 files still read the removed field.
- **§ORIGIN-BIND-REASSIGN (new):** a variable reassigned across origins in one scope needs each read bound to its NEAREST PRECEDING assignment, not name-set membership. `res` was both normalize_path (→PathResult.path) and join_path (→DataResult.data) origin in one file.
- **§INHERITED-ATTR-FALSE-GREEN (new):** when two result types share an INHERITED attribute (DataResult inherits PathResult.path), mypy passes a wrong-field migration silently — the type gate is blind. Only a behavioral VALUE-check (does the attr hold the right value) catches it. Green types on an inherited attr is a false-green.
- **§MYPY-INCREMENTAL-STALE (new):** mypy's incremental cache can report pre-edit errors after an attribute-access change; when file+diff+behavioral all agree but mypy dissents, `--no-incremental` / delete `.mypy_cache` and re-run cold.
- **§PATH-ANCHOR-CONSISTENT (new):** one cwd anchor per block; mixing `$WT`-root and `$WT/quack-core`-relative paths doubles the path (`quack-core/quack-core/...`), matches nothing, and a `grep -v` guard reads the empty result as false-OK. Work-repo analog of §INTERP-ANCHOR.
- **§STASH-BASELINE · §LINE-SHIFT-DELTA · §SOW-COMMIT · §SHARED-MAIN · §COMMIT-MSG-HAZARD · §INTERP-ANCHOR(F11) · §GATE-BAR(F7)** — carried.

## Remaining Track-A ledger (each DIFF-CLEAN, one concern)
- **§SANDBOX R-2** — build minimal per-instance allowed-roots LIST (base.py:33 single base_dir), `is_relative_to(root.resolve())` any root, delete `allow_absolute`. Tests: test_suite.py escape/outside_basedir/unsafe_flag.
- **type-debt-cleanup** — one commit: 17 core/fs style + results.py prop-decorator + 2 base.py IntegrationResult type-arg (Fix-1-revealed). ROUTE empty.
- **service-contract-documented** — write core/fs/SERVICE-CONTRACT.md (public FileSystemService contract, "never raises").

## Directive / Done / Merge / Scope
Directive holds. Done when every claim SHIPPED with commit + DIFF-CLEAN check. APPLY ≠ COMMIT; one concern per commit; whole-subsystem-green = Master's merge gate; never push without Master. R-1 completion for Track-A = transitional state + core/fs-internal-readers-at-0 (F13 scoped); product-wide sweep = Master's charter. §STEP-6 done. Scope: core/fs + stranded callers (done); paths-own routed; ROUTE-to-foreign empty.

## Resume pointer
Worktree `quackverse-fs`, branch `feat/core-fs-completion`, HEAD `c5200f07` (local, unpushed). SHIPPED: R-1 transitional (2e592af9), caller-migration (901c4905/0cbf8d00/0d942f4b), STEP-6 Fix1/2/3 (ce865840/871e9b46/c5200f07), is-file-locked-R3. FINDING: baseline-debt, paths-own-success-mixed. No open ruling. **NEXT (never-stop):** §SANDBOX R-2 build (§4 recon of coerce_path/normalize.py:66 + service/base.py:33 first) → type-debt cleanup commit → service-contract doc → re-declare R-1 SHIPPED against the F13 core/fs-internal-readers-at-0 audit. Each DIFF-CLEAN, cold-mypy + behavioral, prove via stash-baseline, one cwd anchor, report SHA. SOWs commit myself Track-A path only. last_head_sow_repo 8a807bc.
