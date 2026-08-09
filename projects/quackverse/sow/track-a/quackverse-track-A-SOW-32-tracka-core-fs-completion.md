---
sow: quackverse-track-A
n: 32
predecessor: quackverse-track-A-SOW-31-tracka-core-fs-completion.md
legacy_name: SOW-TrackA-core-fs-completion-Rev10.md
project: quackverse
corpus: org
rev: 10
created: 2026-07-09
updated: 2026-07-11
supersedes: 9
status: SUPERSEDED  # SUPERSEDED-BY SOW-TrackA-core-fs-completion-Rev11.md (2026-07-11)
lifecycle: ESCALATION
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs
branch: feat/core-fs-completion
last_host: riverar
last_head_work_repo: 0cbf8d00
last_head_sow_repo: pending-operator-reorg-commit
ledger:
  - claim: r1-step1-success-branch-normalize
    state: SHIPPED
    commit: 0cbf8d00
    check: "RATIFIED A-RATIFY-v2 (absolute interpreter): cd quack-core/src && mypy --strict -m quack_core.core.fs.normalize → 'Success: no issues found'; git diff a0797158..0cbf8d00 = 2 deletions, 0 new errors"
  - claim: result-contract-universalized-R1
    state: PROGRESS
    commit: pending
    check: "UMBRELLA. (b) narrow the .data-unwrap in _extract_path_str [BLOCKED §DATA-UNWRAP-SHAPE — deletion breaks DataResult.data KEEP]; (a) core/fs .success READS→.ok [Bucket 2, §PATHS-SCOPE ruled reads-in/own-out — grep to classify]; (c) OperationResult:49 + protocols.py:31 success removed together [owns results.py:47 prop-decorator under DIFF-CLEAN]. Per-commit gate = DIFF-CLEAN (§GATE-BAR ruled)."
  - claim: baseline-debt-classified
    state: FINDING
    commit: recorded-in-this-rev10-commit
    check: "mypy --strict -p quack_core.core.fs → 41 errors/11 files (A-RATIFY-v2, summary line 'Found 41 errors' proves mypy ran — v1's grep-0 was a false green). 18 non-rewritten: 10 no-untyped-def + 7 type-arg (STYLE→cleanup commit) + 2 prop-decorator (results.py:47 owned by item-c; :195 PathResult.is_relative → cleanup). 0 behavior-class. 23 ABSORB-by-rewrite. ROUTE bucket EMPTY."
  - claim: stranded-callers-forward
    state: DRAFT
    commit: pending
    check: "./.venv/bin/python -c 'from quack_core.integrations.llms import create_integration as c; assert c().initialize().success is True' → exit 0 (baseline False: standalone missing coerce_path; standalone.py:116 calls missing FileSystemService.get_path_info — IN scope, I own the service surface, stranded-caller); fix routes through FileSystemService per §STEP-6-COERCE, NO facade re-widen; runner run_on_file → writes output, 0 Traceback"
  - claim: allowed-roots-sandbox-R2
    state: DRAFT
    commit: pending
    check: "pytest tests/test_fs/test_suite.py -k 'test_path_escape_with_dotdot_blocked or test_absolute_path_outside_basedir_blocked or test_absolute_path_allowed_with_unsafe_flag' → green; §SANDBOX-SCOPE ruled MINIMAL: build per-instance allowed-roots LIST (single base_dir today, base.py:33), is_relative_to(root.resolve()) any root, delete allow_absolute"
  - claim: is-file-locked-resolved-R3
    state: SHIPPED
    commit: "n/a — R-3-A KEEP, no code change"
    check: "rg -n '_is_file_locked' quack-core/src/quack_core/core/fs/service/utility_operations.py → line 335 present (live caller ⇒ KEEP per R-3-A; if ever empty the basis is gone and R-3 reopens)"
  - claim: service-contract-documented
    state: DRAFT
    commit: pending
    check: "test -f quack-core/src/quack_core/core/fs/SERVICE-CONTRACT.md AND grep -q 'never raises' it → public FileSystemService contract WRITTEN at proposed path"
---
# SOW — Track A: core/fs Completion (Rev 10 — gate defined & 0cbf8d00 ratified; item (b) reframed deletion→narrowing; §DATA-UNWRAP-SHAPE escalated)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-11 · **Status:** `RULING-REQUESTED` (item (b) turned out to have two byte-level readings with different blast radii — one silently breaks a KEEP Master ruled — so it's adjudicated on paper, not decided mid-edit)

> **30-second orient.** All of Rev 9's forks RULED: §GATE-BAR = DIFF-CLEAN per commit / whole-subsystem-green at merge; §BASELINE-DEBT = collapse to cleanup + rewrite, ROUTE empty; §OPS/§PATHS/§SANDBOX/§STEP-6 all ruled. `0cbf8d00` RATIFIED real on the gate (A-RATIFY-v2). BUT the pre-mutation read for R-1 item (b) surfaced that "delete the generic `.data` unwrap" and "keep `DataResult.data`" are the SAME code path — deleting it breaks the KEEP. Item (b) is a NARROWING, not a deletion, and which narrowing is a design decision → §DATA-UNWRAP-SHAPE escalated. No mutation this rev.

## What changed from Rev 9
- **§GATE-BAR ruled → gate defined** (DIFF-CLEAN/commit, whole-subsystem-green/merge). Mechanizable, both doctrines honored. All ledger checks now target DIFF-CLEAN.
- **`0cbf8d00` RATIFIED** on the real gate via A-RATIFY-v2 — but only after catching that A-RATIFY-**v1 false-greened** (interpreter subdir trap → empty stream → `grep -c`=0 read as "clean"). Ledger check updated to cite v2.
- **§BASELINE-DEBT corrected + finalized** (below): the 18 non-rewritten split confirmed, ROUTE bucket EMPTY.
- **R-1 item (b) reframed** deletion→narrowing after the §4 read (below) — §DATA-UNWRAP-SHAPE escalated.
- **`baseline-debt-classified` FINDING rebound** to its recording commit (this rev's), per Master's refinement — not `n/a — recon`.
- Rulings banked: §OPS-BOUNDARY (keep predicates, narrow bare `except:`), §PATHS-SCOPE (reads-of-fs in / paths'-own out — grep classifies), §STEP-6-COERCE, §SANDBOX-SCOPE, standalone.py:116 (mine, stranded-caller).

## §BASELINE-DEBT — FINALIZED (byte-grounded, A-RATIFY-v2 + A4-R1c2-read)
41 baseline mypy errors, mypy-run-proven (summary line `Found 41 errors in 11 files`). Split:
- **23 ABSORB-by-rewrite** — `_internal`/`_ops`/`service` files that steps 4–6 rewrite; come out whole-file-clean naturally (discharges their merge obligation).
- **18 non-rewritten** = **17 pure-style** (`no-untyped-def` ×10 + `type-arg` ×7) → one `core/fs type-debt cleanup` commit; **+ 2 `prop-decorator`** split: `results.py:47` (the `success` property) owned by item (c) under DIFF-CLEAN (item (c) edits that line); `results.py:195` (`PathResult.is_relative`, an untouched line) → the cleanup commit.
- **0 behavior-class** among the 18 (confirmed: no `attr-defined`/`no-any-return`). The 2 real bugs (`standalone.py:116`, `_internal/checksums.py:24`) are in the ABSORB set.
- **ROUTE bucket = EMPTY.** Nothing leaves core/fs — better than Rev 8's route-plugin.py plan.

## The §4 read that reframed item (b) (A4-R1c2-read)
`_extract_path_str`'s `.data` branch (normalize.py:49-56) extracts a path from `obj.data` for ANY object with a `.data` attr, guarded by `isinstance(obj.data,(str,Path)) or __fspath__`. Master ruled: kill the **generic `HasData{data: Any}`** unwrap, KEEP **`DataResult.data`**. **The problem: this one branch serves BOTH.** `FsPathLike` (protocols.py:38) lists `HasData` as a valid coercion input; `_extract_path_str` is the coercion for every `FsPathLike`; so a `DataResult`/`PathResult` passed to `coerce_path` reaches its payload THROUGH this branch. **Deleting it outright removes the only path by which `DataResult.data` gets coerced — breaking the KEEP.** Item (b) is therefore a narrowing, not a deletion.

> ## RULING REQUESTED — §DATA-UNWRAP-SHAPE (blocks item (b))
> "Delete the generic `.data` unwrap, keep `DataResult.data`" has two byte-level readings with different blast radii; the wrong one silently breaks the §FORK-A KEEP. Which narrowing?
> - **Option NARROW (my lean):** gate the `.data` extraction on `hasattr(obj, "ok")` — i.e. extract `.data` only from **typed Results** (`DataResult`/`PathResult`/`BaseResult`-shaped), drop the reach into arbitrary `.data`-bearing objects. Preserves the `DataResult.data` KEEP; removes the generic `HasData` reach. Localized to `normalize.py`. Behavioral check: `DataResult(ok=True, data="/tmp/x")` still coerces; a plain `class X: data="/tmp/x"` (no `ok`) no longer does.
> - **Option REMOVE-HASDATA-TYPE:** additionally drop `HasData` from the `FsPathLike` union (protocols.py:38) so the type system stops advertising arbitrary-`.data` as coercible. Bigger — protocol-touching, and it changes the surface Stream C's `.data` linter keys on (coordinate with C).
> **My lean: NARROW** — it's the minimal change that honors both the KEEP and the "kill generic unwrap" intent, localized, and doesn't perturb C's linter surface. REMOVE-HASDATA-TYPE is the "more correct at the type layer" version but drags in the protocol + a cross-stream coordination; I'd sequence it as a separate later commit if you want it at all. Rule NARROW-only, or NARROW-now + REMOVE-HASDATA-later, or REMOVE-both-now.

## Banked rulings (this rev, ledgered/directive)
§GATE-BAR (DIFF-CLEAN/commit, whole-subsystem/merge) · §OPS-BOUNDARY (keep predicates; narrow bare `except:`→specific; `find_ops.py:31` keep-or-raise per its return path) · §PATHS-SCOPE (reads-of-fs-results migrate .success→.ok IN; paths'-own-result-fields OUT→route; grep classifies) · §R-3-PATHS (only `context.py` frozen; utils/resolver are live callers) · §SANDBOX-SCOPE (minimal per-instance roots-LIST, build-not-extend) · §STEP-6-COERCE (fix caller forward, no facade re-widen) · standalone.py:116 (mine, stranded-caller).

## Directive / Done / Merge / Scope
Directive unchanged (step-2 reframe holds). Done when every ledger claim SHIPPED with commit + DIFF-CLEAN gate check. APPLY ≠ COMMIT; one concern per commit; DIFF-CLEAN per commit; whole-subsystem-green = Master's merge gate; never push without Master. Scope: core/fs + stranded callers; core/paths reads-of-fs IN / own-contract OUT; nothing routes (ROUTE bucket empty).

## Doctrine-drift log (for DOCS-SORT)
- **§INTERP-ANCHOR (3rd instance — escalate to F):** a venv invoked by cwd-relative `./.venv/bin/*` is unanchored and false-greens in a subdir. Instances: A4-R1c1 (mine), and now **A-RATIFY-v1 (Master's own block)** — where it produced a `grep -c`=0 that read as "baseline clean." Relay-wide trap, not just my habit. Fix: absolute `$WT`-rooted interpreter paths in every block; and any tool-count check must show the tool's own summary line as proof-of-run (a bare `grep -c` can't tell clean from didn't-run).
- **§DATA-UNWRAP-SHAPE (new):** "delete X" where X is a shared code path serving both a KILL-target and a KEEP-target is not a deletion — it's a narrowing, and which narrowing is a ruling. Read the path's consumers before scoping a deletion as mechanical.
- **§GATE-BAR (RULED, F7)** · **§EMPTY-RANGE (F8)** · **§FINDING-STATE (used, refinement: bind to recording commit)** · §GATE-DEF · §KEEP-NO-SHA · §ENUM (F3) · §GATE-SCOPE (F6) · §NAMING — carried.

## Resume pointer
Worktree `quackverse-fs`, branch `feat/core-fs-completion`, HEAD `0cbf8d00` (local, unpushed, ratified real). SHIPPED: `r1-step1` (gate-clean, A-RATIFY-v2), `is-file-locked-R3` (KEEP). FINDING: `baseline-debt-classified` (bound to this rev). **BLOCKED §DATA-UNWRAP-SHAPE:** item (b) narrowing shape. **BLOCKED §PATHS-SCOPE grep:** Bucket-2 reads-vs-own classification (one grep, then migrate the reads). **READY on §DATA-UNWRAP-SHAPE ruling:** item (b) lands DIFF-CLEAN as first commit under the gate. **QUEUED:** item (c) (owns results.py:47), type-debt cleanup commit (17+results.py:195), §SANDBOX build, §STEP-6 fix, §OPS narrowings. Interpreter paths ABSOLUTE `$WT/.venv/bin/*`, every block, show tool summary line. SOWs to `.../quackverse/track-a`.
