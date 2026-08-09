---
sow: quackverse-track-A
n: 31
predecessor: quackverse-track-A-SOW-30-tracka-core-fs-completion.md
legacy_name: SOW-TrackA-core-fs-completion-Rev9.md
project: quackverse
corpus: org
rev: 9
created: 2026-07-09
updated: 2026-07-11
supersedes: 8
status: SUPERSEDED  # SUPERSEDED-BY SOW-TrackA-core-fs-completion-Rev10.md (2026-07-11)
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
    check: "cd quack-core/src && mypy --strict -m quack_core.core.fs.normalize → 'Success' (A4-GATE-2); git diff a0797158..0cbf8d00 = 2 deletions, 0 new ruff/mypy errors; rg 'obj, \"success\"' normalize.py → 0"
  - claim: result-contract-universalized-R1
    state: PROGRESS
    commit: pending
    check: "UMBRELLA. (b) generic HasData/.data-unwrap removal [core/fs-only, READY on §GATE-BAR]; (a) core/fs .success READS→.ok [Bucket 2, blocked §PATHS-SCOPE]; (c) OperationResult:49 + protocols.py:31 success removed together [endpoint clear; this commit also fixes results.py's 12 + protocols.py's 1 mypy errors per §BASELINE-DEBT]. Per-commit gate bar pending §GATE-BAR."
  - claim: baseline-debt-classified
    state: FINDING
    commit: "n/a — recon finding A4-DEBTMAP (read-only, no code change)"
    check: "mypy --strict -p quack_core.core.fs → 41 errors/11 files mapped: ~24 ABSORB-by-rewrite (_internal/_ops/service), 13 ABSORB-by-R1-item-c (results.py 12 + protocols.py 1), 5 ROUTE (plugin.py 4 + __init__.py 1). Re-runnable: the file grouping reproduces from the same command."
  - claim: stranded-callers-forward
    state: DRAFT
    commit: pending
    check: "./.venv/bin/python -c 'from quack_core.integrations.llms import create_integration as c; assert c().initialize().success is True' → exit 0 (baseline False: standalone missing coerce_path; ALSO standalone.py:116 calls missing FileSystemService.get_path_info — attr-defined, a step-6 clue that a service method was renamed/removed); fix routes through FileSystemService per §STEP-6-COERCE, NO facade re-widen; runner run_on_file → writes output, 0 Traceback"
  - claim: allowed-roots-sandbox-R2
    state: DRAFT
    commit: pending
    check: "pytest tests/test_fs/test_suite.py -k 'test_path_escape_with_dotdot_blocked or test_absolute_path_outside_basedir_blocked or test_absolute_path_allowed_with_unsafe_flag' → green; §SANDBOX-SCOPE ruled MINIMAL: build per-instance allowed-roots LIST (single base_dir today, base.py:33), is_relative_to(root.resolve()) any root, delete allow_absolute. No cathedral."
  - claim: is-file-locked-resolved-R3
    state: SHIPPED
    commit: "n/a — R-3-A KEEP, no code change"
    check: "rg -n '_is_file_locked' quack-core/src/quack_core/core/fs/service/utility_operations.py → line 335 present (live caller ⇒ KEEP per R-3-A; if ever empty the KEEP basis is gone and R-3 reopens)"
  - claim: service-contract-documented
    state: DRAFT
    commit: pending
    check: "test -f quack-core/src/quack_core/core/fs/SERVICE-CONTRACT.md AND grep -q 'never raises' it → public FileSystemService contract WRITTEN at proposed path"
---
# SOW — Track A: core/fs Completion (Rev 9 — baseline-debt mapped; my "mostly absorbed" lean corrected; §GATE-BAR is the unblock)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-11 · **Status:** `RULING-REQUESTED` (the per-commit gate bar — whole-file-clean vs diff-clean — is a two-doctrine conflict I cannot self-resolve; it defines the gate, and nothing builds on an undefined gate)

> **30-second orient.** A4-DEBTMAP mapped the 41 baseline mypy errors against R-1's rewrite scope and PARTIALLY FALSIFIED my Rev-8 lean ("mostly absorbed"): the biggest error-file is `results.py` (12), which R-1 does NOT rewrite (types already conform). Corrected split: ~24 ABSORB-by-rewrite, 13 ABSORB-by-R1-item-(c) (results.py+protocols.py, fixed at the success-removal commit that already edits them), 5 genuinely ROUTE (plugin.py+__init__.py). That correction surfaces the real fork: **§GATE-BAR** — when a commit touches a file carrying pre-existing errors, does "gate-green" mean the WHOLE FILE goes clean, or only that the commit introduces none? The B-lesson pushes whole-file; one-concern-per-commit pushes diff-clean. They conflict; I won't pick between two doctrines alone.

## What changed from Rev 8
- **A4-DEBTMAP run (read-only)** — recorded as ledger `baseline-debt-classified` (state FINDING, lifecycle-RECON-style: a verified observation, no code change).
- **SELF-CORRECTION** of my Rev-8 §BASELINE-DEBT lean (below) — "mostly absorbed" was optimistic; the honest split is ~26/15, refined to ~37 ABSORB / 5 ROUTE only once R-1 item (c)'s file-touch is counted.
- **§GATE-BAR escalated** — the fork inside §BASELINE-DEBT, now the blocking question.
- **Two real bugs confirmed** (D3): `standalone.py:116` (no-any-return + attr-defined `get_path_info` — a step-6 clue) and `_internal/checksums.py:24` (no-any-return). Both ABSORB-path.
- **Stale fs tests have a clean realign target** (D4): they import moved/sealed `_internal` symbols; `_internal/__init__.py` now declares `__all__=[]` + "🛑 DO NOT IMPORT" — the migration deliberately sealed it and moved coercion to `normalize`. Realign = repoint imports; ABSORB (step 4).
- **Third fork grounded** (D5): `_ops` already mostly RAISES; the boundary question is narrow (a few `except: pass` swallows), not a subsystem rewrite. Detail below.

> ## SELF-CORRECTION (named, not buried)
> Rev 8 I leaned "most of the 41 fall in `service/`, absorbed by the rewrite." **A4-DEBTMAP falsified the distribution:** the largest error-file is `results.py` (12 of 41), which R-1 does NOT rewrite — the Rev-6 step-2 read established the result types already conform (no per-type field migration). So those 12 are not absorbed by any rewrite step. Corrected map below. (`results.py`+`protocols.py` DO get touched by R-1 item (c)'s `success` removal, so they're absorbable there — but by a different mechanism than I claimed, and that distinction is exactly what makes §GATE-BAR matter.)

## The corrected §BASELINE-DEBT map (byte-grounded, A4-DEBTMAP)
**ABSORB by rewrite (steps 4–6 rewrite these files):** `_internal/checksums.py` (1), `_internal/file_info.py` (1), `_ops/serialization_ops.py` (1), `service/full_class.py` (9), `service/standalone.py` (6), `service/structured_data.py` (4), `service/__init__.py` (1) = ~23, PLUS the 3 stale-test realigns (D4) + both `standalone.py:116` bugs (D3).
**ABSORB by R-1 item (c)** (the `success`-removal commit already edits these): `results.py` (12) + `protocols.py` (1) = 13.
**ROUTE — genuinely outside any R-1 commit:** `plugin.py` (4) + `__init__.py` (1) = 5 style errors (`type-arg`/`no-untyped-def`). Route like the `examples/` parse error, or a micro-cleanup stream.

> ## RULING REQUESTED — §GATE-BAR (blocking; defines the per-commit gate)
> **When an R-1 commit touches a file that carries PRE-EXISTING errors, what is "gate-green" for that commit?**
> - **Option WHOLE-FILE:** the touched file must end ruff+mypy-strict clean — e.g. item (c) edits `results.py`, so that commit must clear all 12 of results.py's errors, not just its 2 changed lines. Pro: no narrow proxy (the B-lesson); the file is actually green. Con: pulls pre-existing debt into a behavior commit, straining one-concern-per-commit.
> - **Option DIFF-CLEAN:** the commit must introduce zero new errors; pre-existing ones on untouched lines don't block it (they route/absorb separately). Pro: one concern per commit; behavior commits stay small. Con: the file stays partly red after the commit — a "green" that's narrower than the file.
> **They genuinely conflict** (B-lesson vs one-concern-per-commit), which is why this is Master's, not mine. **My lean: a scoped middle** — WHOLE-FILE for files R-1 *substantively rewrites* (steps 4–6: the whole point is those files come out clean), DIFF-CLEAN for files R-1 only *grazes* (item (c) touches `results.py:49`/`protocols.py:31` for the `success` removal — require those files' errors fixed only if cheap, else route). But that's me splitting two doctrines with a third; you may prefer one clean rule. Rule it and the gate is defined.

## Also requested (carried, now grounded)
- **§BASELINE-DEBT (corrected map above)** — confirm ABSORB/ROUTE split; specifically confirm `plugin.py`+`__init__.py` (5) ROUTE out (my lean), and whether the `standalone.py:116 get_path_info` attr-defined is a step-6 signal (service method renamed/removed) worth a heads-up to whoever owns the service surface.
- **§PATHS-SCOPE / §R-3-PATHS (Rev 7)** — Bucket-2 `.success`→`.ok` in `core/paths` still awaits remit + frozen-boundary.
- **Third fork — §OPS-BOUNDARY (grounded, D5):** `_ops` already RAISES natively (`serialization_ops.py:30,43` ValueError; `find_ops.py:18` NotADirectoryError). The only open sites are swallows: `find_ops.py:31` `except OSError`, `file_info.py:48` `except (…): pass`. **Fork:** do these become raises (strict — every failure propagates) or stay best-effort predicates (they back `exists()`-style bool checks where a swallow is correct)? **My lean:** KEEP them as predicates — a bare `except: pass` backing a boolean introspection is the legitimate value-returning case R-1 itself carves out ("`exists()`→bool predicates may return values"). Confirm.

## Banked rulings
§SANDBOX-SCOPE (minimal per-instance roots, build-not-extend), §STEP-6-COERCE (fix caller forward, no facade re-widen) — both ledgered.

## Directive / Done / Merge / Scope
Directive unchanged (step-2 reframe holds; forks fold as ruled). Done when every ledger claim SHIPPED with commit + real-gate check per §GATE-BAR. APPLY ≠ COMMIT; one concern per commit; repo-wide + all-of-core/fs green = merge gate (Master sequences); never push without Master. Scope: core/fs + stranded callers; core/paths pending §PATHS-SCOPE; plugin.py/__init__.py + examples parse-error routed; foreign items untouched.

## Doctrine-drift log (for DOCS-SORT)
- **§GATE-BAR (new, escalated):** the whole-file-clean vs diff-clean conflict on a commit touching pre-existing-red files — a real B-lesson-vs-one-concern collision the schema should give a standing rule for, so streams don't re-escalate it per repo.
- **§FINDING-STATE (new):** used ledger state `FINDING` for `baseline-debt-classified` — a verified read-only observation, not a landed change; commit `n/a — recon`. If the schema lacks a first-class recon-finding state distinct from SHIPPED, this is the gap.
- **§EMPTY-RANGE** · **§GATE-DEF** · **§INTERP-ANCHOR** · **§KEEP-NO-SHA** · **§ENUM (F3)** · **§GATE-SCOPE (F6)** · **§NAMING** — carried.

## Resume pointer
Worktree `quackverse-fs`, branch `feat/core-fs-completion`, HEAD `0cbf8d00` (local, unpushed, safe). SHIPPED: `r1-step1` (gate-clean), `is-file-locked-R3` (KEEP). FINDING: `baseline-debt-classified` (map above). **BLOCKED on §GATE-BAR** (defines the per-commit gate) + §PATHS-SCOPE/§R-3-PATHS (Bucket 2). **READY on §GATE-BAR:** R-1 item (b) generic-`.data`-unwrap (core/fs-only) lands first under the newly-defined gate. **RULED, queued:** §SANDBOX-SCOPE, §STEP-6-COERCE. §OPS-BOUNDARY lean = keep predicates. Interpreter paths absolute `$WT/.venv/bin/*`. SOWs to `.../quackverse/track-a`.
