---
sow: quackverse-track-A
n: 30
predecessor: quackverse-track-A-SOW-29-tracka-core-fs-completion.md
legacy_name: SOW-TrackA-core-fs-completion-Rev8.md
project: quackverse
corpus: org
rev: 8
created: 2026-07-09
updated: 2026-07-11
supersedes: 7
status: SUPERSEDED  # SUPERSEDED-BY SOW-TrackA-core-fs-completion-Rev9.md (2026-07-11)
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
    check: "GATE (not behavioral proxy): cd quack-core/src && mypy --strict -m quack_core.core.fs.normalize → 'Success: no issues found' (A4-GATE-2, confirmed); git diff a0797158..0cbf8d00 = 2 deletions, introduces 0 new ruff/mypy errors, none at edit site (the file's 13 ruff + C901 are pre-existing, and the .success-branch removal LOWERED complexity 13→12); rg 'obj, \"success\"' normalize.py → 0"
  - claim: result-contract-universalized-R1
    state: PROGRESS
    commit: pending
    check: "UMBRELLA. (a) core/fs *Result .success READS .success→.ok [Bucket 2, blocked §PATHS-SCOPE]; (b) generic HasData/.data-unwrap removed, DataResult.data KEPT [core/fs-only, ready]; (c) OperationResult:49 + BaseResult success removed together, callers-first [endpoint clear]. NOTE: 'gate-green' per commit is UNDEFINED until §BASELINE-DEBT ruled — core/fs is NOT green at base a0797158."
  - claim: stranded-callers-forward
    state: DRAFT
    commit: pending
    check: "./.venv/bin/python -c 'from quack_core.integrations.llms import create_integration as c; assert c().initialize().success is True' → exit 0 (baseline False: standalone has no coerce_path — ALSO standalone.py:116 refs a missing FileSystemService.get_path_info, a real attr-defined found at A4-GATE-2; fix routes integrations/core/base.py through FileSystemService per §STEP-6-COERCE, NO facade re-widen); AND runner run_on_file → writes output/<stem>.<run_id>.json, 0 Traceback"
  - claim: allowed-roots-sandbox-R2
    state: DRAFT
    commit: pending
    check: "pytest tests/test_fs/test_suite.py -k 'test_path_escape_with_dotdot_blocked or test_absolute_path_outside_basedir_blocked or test_absolute_path_allowed_with_unsafe_flag' → green; §SANDBOX-SCOPE ruled MINIMAL: ctor is single base_dir today (base.py:33) → BUILD minimal per-instance allowed-roots LIST, is_relative_to(root.resolve()) any root, delete allow_absolute. No root-mgmt API / no cathedral."
  - claim: is-file-locked-resolved-R3
    state: SHIPPED
    commit: "n/a — R-3-A KEEP, no code change"
    check: "rg -n '_is_file_locked' quack-core/src/quack_core/core/fs/service/utility_operations.py → line 335 present (live caller ⇒ KEEP per R-3-A; if ever empty the KEEP basis is gone and R-3 reopens)"
  - claim: service-contract-documented
    state: DRAFT
    commit: pending
    check: "test -f quack-core/src/quack_core/core/fs/SERVICE-CONTRACT.md AND grep -q 'never raises' it → public FileSystemService contract WRITTEN at proposed path"
---
# SOW — Track A: core/fs Completion (Rev 8 — real gate run; 0cbf8d00 ratified type-clean; core/fs NOT green at baseline → §BASELINE-DEBT escalated)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-11 · **Status:** `RULING-REQUESTED` (per-commit "gate-green" is undefined until §BASELINE-DEBT is ruled — core/fs is red at base a0797158 through no fault of Track A)

> **30-second orient.** Ran the REAL gate (ruff + mypy-strict + fs-tests), not the behavioral proxy — the B-lesson applied to myself. Result: `0cbf8d00` is mypy-strict clean (ratified SHIPPED, check rewritten to the gate). BUT `core/fs` is NOT green at baseline `a0797158`: 41 mypy-strict errors / 11 files + 3 stale fs-test collections + 13 ruff on normalize — **none introduced by me**. That means "verify against the scoped core/fs gate" is undefined, because the scoped gate is red at baseline. §BASELINE-DEBT is the one ruling that must land before I build R-1 further. §SANDBOX-SCOPE + §STEP-6-COERCE rulings banked; third fork (_ops boundary) being grounded in parallel.

## What changed from Rev 7
- **Git false-alarm CORRECTED (self-correction, below).** I escalated an empty `a0797158..HEAD` range as a possible lost commit; ground-truth (A4-GITSTATE) proved `0cbf8d00` was never lost.
- **Real gate run (A4-GATE-2)**, correctly invoked (mypy module-qualified from src root; fs-tests scoped). `0cbf8d00`'s ledger check REWRITTEN from behavioral assertion → the gate (mypy-strict clean + zero-new-errors diff). Stays SHIPPED — it earned it on the real gate, not a proxy.
- **§BASELINE-DEBT surfaced** — core/fs red at baseline; escalated below with byte evidence.
- **§SANDBOX-SCOPE RULED** minimal per-instance allowed-roots (no cathedral); bytes confirm BUILD-not-extend (single base_dir today). **§STEP-6-COERCE RULED** fix-forward-through-service, no facade re-widen. Both banked into the ledger/directive.
- **Real finding:** `standalone.py:116` references a missing `FileSystemService.get_path_info` (mypy attr-defined) — same module as the `coerce_path` stranded caller; folded into `stranded-callers-forward`.

> ## SELF-CORRECTION (named, not buried)
> Last turn I read an empty `git log a0797158..HEAD` + empty `git diff --name-only` as the durability tripwire firing — a possibly-lost `0cbf8d00` — and escalated it as such. **A4-GITSTATE falsified that:** HEAD IS `0cbf8d00` on `feat/core-fs-completion`, `cat-file` confirms the object, the branch contains it, `worktree list` shows `quackverse-fs @ 0cbf8d00`, working tree is the 164-line change, reflog is benign (a `reset: moving to HEAD` no-op). The commit was never at risk. The tripwire I built is sound; my *reading* of its first ambiguous signal jumped to worst-case instead of proving the endpoints first. Lesson banked (§EMPTY-RANGE below): an empty rev-range is "prove the endpoints resolve to what you think" BEFORE it is "the commit is gone."

## The real-gate result (byte-grounded, A4-GATE-2)
- **mypy --strict on `normalize.py`** (my file, correctly invoked): `Success: no issues found`. `0cbf8d00` is type-clean — the true verdict A-GATE-1 never got (it hit the hyphen-dir invocation trap).
- **mypy --strict on the `core/fs` package: 41 errors / 11 files — all pre-existing, `normalize.py` NOT among them.** Classes: `no-untyped-def` (service/full_class.py, service/__init__.py, __init__.py), `type-arg` untyped `dict` (standalone.py, plugin.py), and two that are more than style — `standalone.py:116` `attr-defined` (missing `FileSystemService.get_path_info`, a real broken ref) + `no-any-return`.
- **fs tests ABORT at collection — stale against the ALREADY-MOVED `_internal`:** `test_path_utils.py` imports `_internal.path_utils` (gone), `test_utils.py` imports `_compute_checksum` from `_internal` (gone), `test_operations.py` errors too. These are MY subsystem's tests, red at baseline — not a foreign conftest I can scope around. `pytest tests/test_fs` is unusable as a working gate until they're realigned.
- **ruff on `normalize.py`:** 13 pre-existing, **0 introduced by me** (`git diff` = 2 deletions; the two "line 25" hits are the untouched `def` signature; my removal LOWERED C901 complexity).

> ## RULING REQUESTED — §BASELINE-DEBT (the blocking one)
> **The DoD says "make verify-full green," but `core/fs` is NOT green at base `a0797158`:** 41 mypy-strict errors + 3 stale fs-test collections + 13 ruff on normalize, none of it Track A's doing. So "verify against the scoped core/fs gate" is undefined — the scoped gate is red before I touch anything. Three ways, your ruling:
> 1. **R-1's rewrite absorbs it** (my lean) — steps 4–6 rewrite `_internal`/`_ops`/`service`, and the touched files get their annotations / `dict[...]` params / `raise-from` fixed AS PART of the rewrite; stale fs tests realigned to the current `_internal` surface as their modules are rewritten. Forward-fix, not a bulk chore. Implies **per-commit gate = ruff + mypy-strict clean on the files THIS commit touches** (achievable, catches regressions), with **all-of-core/fs green as the MERGE gate you sequence** — the §GATE-SCOPE split, one level down at the type/test layer.
> 2. **Dedicated cleanup precedes R-1** — make core/fs gate-green first, then land R-1 on green. Cleaner gate story, but a large diff colliding with my in-flight migration, front-loading work the rewrite redoes.
> 3. **Route the non-R-1 pieces as findings** — the `standalone.py:116 get_path_info` broken ref and the stale fs tests may not be R-1's at all (like the `examples/` parse error you routed to B).
> **My proposal:** option 1 + the per-commit-touched-files gate definition. The recon block I'm running in parallel maps the 41 errors against R-1's rewrite scope, so you can rule on how much option 1 actually absorbs vs what needs routing (option 3).

## Banked rulings (this rev)
- **§SANDBOX-SCOPE (RULED):** minimal per-instance allowed-roots — R-2's three properties (resolve-then-check, per-instance, roots-LIST), safe-by-default, never `allow_absolute=True`. Bytes say BUILD-not-extend (ctor is single `base_dir` today, `base.py:33`). No root-management API, no cathedral.
- **§STEP-6-COERCE (RULED):** `integrations/core/base.py`'s stranded `coerce_path` caller fixes forward through `FileSystemService` (or imports the public `normalize` module per D12) — the facade stays narrow, never re-widened.
- **§PATHS-SCOPE / §R-3-PATHS (Rev 7, still open):** Bucket-2 `.success`→`.ok` in `core/paths` still awaits the remit + frozen-boundary rulings.

## Third fork (to resurface grounded) + never-stop lane
The third fork is the `_ops`-raises-vs-returns boundary (directive step 4): does `_ops` stop catching/returning Results and raise instead, and where do the legitimate value-returning predicates (`exists()`→bool, batch ops) sit. I'm grounding it now with a read-only `_ops` recon (file:line + the two options + my lean), alongside the §BASELINE-DEBT error-mapping — both gated by nothing. R-1 item (b) (generic-`.data`-unwrap removal, core/fs-only) is ready to land the moment §BASELINE-DEBT defines what gate it must pass.

## Directive / Done / Merge / Scope
Directive unchanged (step-2 reframe holds; forks fold in as ruled). Done when every ledger claim SHIPPED with commit + the REAL gate check (not behavioral proxy). APPLY ≠ COMMIT; one concern per commit; per-commit gate per §BASELINE-DEBT ruling; repo-wide + all-of-core/fs green = merge gate (Master's sequencing); never push without Master. Scope: core/fs + stranded callers; `core/paths` pending §PATHS-SCOPE; foreign items recorded, untouched.

## Doctrine-drift log (for DOCS-SORT)
- **§EMPTY-RANGE (new):** an empty `git rev-range` (`log`/`diff A..HEAD`) is "prove the endpoints resolve as expected" BEFORE "the commit is lost" — a sha with multiple refs pointing at it, or a cwd/terminal wander, produces a benign empty range that mimics the durability-failure signal. Ground-truth read-only (rev-parse HEAD, cat-file, reflog, worktree list) before recovering anything. Paid: A4 false-alarm, caught in one block, zero harm.
- **§GATE-DEF (new, pending §BASELINE-DEBT):** when a subsystem is red at baseline through no fault of the stream, "the scoped gate" must be defined as touched-files-clean per-commit + whole-subsystem-green as merge gate — else the stream is graded on pre-existing debt. Same class as §GATE-SCOPE, at the type/test layer.
- **§INTERP-ANCHOR** · **§KEEP-NO-SHA** · **§ENUM (F3)** · **§GATE-SCOPE (F6)** · **§NAMING** — carried.

## Resume pointer
Worktree `quackverse-fs`, branch `feat/core-fs-completion`, HEAD `0cbf8d00` (local, unpushed, CONFIRMED safe). SHIPPED: `r1-step1` (0cbf8d00, gate-clean), `is-file-locked-R3` (KEEP). **BLOCKED on §BASELINE-DEBT:** the definition of per-commit gate-green. **BLOCKED on §PATHS-SCOPE/§R-3-PATHS:** Bucket-2 `.success`→`.ok` in core/paths. **READY (on §BASELINE-DEBT):** generic-`.data`-unwrap removal (core/fs-only). **RULED, queued:** §SANDBOX-SCOPE (build minimal roots-LIST), §STEP-6-COERCE (fix caller forward). Grounding: `_ops` boundary (third fork) + 41-error scope-map, read-only, in parallel. Interpreter paths absolute `$WT/.venv/bin/*`. SOWs to `.../quackverse/track-a`.
