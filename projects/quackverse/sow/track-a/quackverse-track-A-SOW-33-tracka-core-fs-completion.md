---
sow: quackverse-track-A
n: 33
predecessor: quackverse-track-A-SOW-32-tracka-core-fs-completion.md
legacy_name: SOW-TrackA-core-fs-completion-Rev11.md
project: quackverse
corpus: org
rev: 11
created: 2026-07-09
updated: 2026-07-11
supersedes: 10
status: SUPERSEDED  # SUPERSEDED-BY SOW-TrackA-core-fs-completion-Rev12.md (2026-07-11)
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs
branch: feat/core-fs-completion
last_host: riverar
last_head_work_repo: 0d942f4b
last_head_sow_repo: f547bc2
ledger:
  - claim: r1-step1-success-branch-normalize
    state: SHIPPED
    commit: 0cbf8d00
    check: "cd quack-core/src && mypy --strict -m quack_core.core.fs.normalize → 'Success' (A-RATIFY-v2, proof-of-run); git diff a0797158..0cbf8d00 = 2 deletions, 0 new errors"
  - claim: r1-itemb-data-unwrap-narrowed
    state: SHIPPED
    commit: 0d942f4b
    check: "4-part gate (A4-R1c2-narrow-v2): behavioral BOTH directions — DataResult(ok=True,data='/tmp/x') coerces AND plain class X:data='/tmp/x' (no ok) raises TypeError; mypy --strict -m quack_core.core.fs.normalize → 'Success'; ruff = 13 (pre-existing, my diff adds 0 → DIFF-CLEAN); whole-pkg mypy still 'Found 41' (no regression). NARROW per DATA-UNWRAP-SHAPE: ok-gate on the .data branch, DataResult.data kept, generic HasData bag killed."
  - claim: result-contract-universalized-R1
    state: PROGRESS
    commit: pending
    check: "UMBRELLA. (b) DONE → 0d942f4b. (a) core/fs .success READS→.ok [Bucket 2, §PATHS-SCOPE ruled reads-in/own-out — grep classifies next]; (c) OperationResult:49 + protocols.py:31 success removed together, callers-first [owns results.py:47 prop-decorator under DIFF-CLEAN]. REMOVE-HASDATA-TYPE deferred to A-final-step / C-linter coordination (Master owns). Per-commit gate = DIFF-CLEAN."
  - claim: baseline-debt-classified
    state: FINDING
    commit: f547bc2
    check: "mypy --strict -p quack_core.core.fs → 'Found 41 errors' (A-DEBT-CONFIRM proof-of-run). 18 non-rewritten = 10 no-untyped-def + 7 type-arg + 2 prop-decorator; 0 behavior-class (attr-defined/no-any-return/union-attr/call-arg NONE) → ROUTE bucket EMPTY. 23 ABSORB-by-rewrite. Cleanup: 17 style + results.py:195; results.py:47 rides item (c)."
  - claim: stranded-callers-forward
    state: DRAFT
    commit: pending
    check: "./.venv/bin/python -c 'from quack_core.integrations.llms import create_integration as c; assert c().initialize().success is True' → exit 0 (baseline False: standalone missing coerce_path; standalone.py:116 calls missing FileSystemService.get_path_info — IN scope, I own the service surface); fix routes through FileSystemService per §STEP-6-COERCE, NO facade re-widen; runner run_on_file → writes output, 0 Traceback"
  - claim: allowed-roots-sandbox-R2
    state: DRAFT
    commit: pending
    check: "pytest tests/test_fs/test_suite.py -k 'test_path_escape_with_dotdot_blocked or test_absolute_path_outside_basedir_blocked or test_absolute_path_allowed_with_unsafe_flag' → green; §SANDBOX-SCOPE MINIMAL: build per-instance allowed-roots LIST (single base_dir today base.py:33), is_relative_to(root.resolve()) any root, delete allow_absolute"
  - claim: is-file-locked-resolved-R3
    state: SHIPPED
    commit: "n/a — R-3-A KEEP, no code change"
    check: "rg -n '_is_file_locked' quack-core/src/quack_core/core/fs/service/utility_operations.py → line 335 present (live caller ⇒ KEEP per R-3-A; if ever empty the basis is gone and R-3 reopens)"
  - claim: service-contract-documented
    state: DRAFT
    commit: pending
    check: "test -f quack-core/src/quack_core/core/fs/SERVICE-CONTRACT.md AND grep -q 'never raises' it → public FileSystemService contract WRITTEN at proposed path"
---
# SOW — Track A: core/fs Completion (Rev 11 — item (b) SHIPPED DIFF-CLEAN; two R-1 commits banked; SOW-commit discipline corrected)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-11 · **Status:** `PROGRESS` (two R-1 commits landed gate-clean; §PATHS-SCOPE grep next; no open ruling blocks)

> **30-second orient.** R-1 item (b) SHIPPED as `0d942f4b` — the first commit under the DIFF-CLEAN gate, and it earned it: the gate caught a cosmetic E501 I introduced (ruff 13→14), I fixed only my own line (never `ruff --fix`), re-gated to 13, then committed. Two R-1 commits now banked (`0cbf8d00` step-1, `0d942f4b` item-b), both four-part-verified. All Rev-10 rulings received (§DATA-UNWRAP-SHAPE = NARROW; §BASELINE-DEBT confirmed ROUTE-empty). No open ruling — next is the §PATHS-SCOPE grep, then item (a)/(c) + cleanup, gated by nothing. Records now durable: `last_head_sow_repo` carries the verified `f547bc2`, and I commit my own SOWs from here (§SOW-COMMIT).

## What changed from Rev 10
- **R-1 item (b) SHIPPED `0d942f4b`** — the `.data`-unwrap NARROW (ok-gate), DIFF-CLEAN four-part verified. New ledger claim `r1-itemb-data-unwrap-narrowed`.
- **§DATA-UNWRAP-SHAPE ruled NARROW-now** / REMOVE-HASDATA-TYPE deferred to the A-final-step + C-linter coordination Master owns. Banked.
- **§BASELINE-DEBT byte-confirmed** (A-DEBT-CONFIRM, proof-of-run): 0 behavior-class, ROUTE bucket EMPTY. `baseline-debt-classified` FINDING rebound to `f547bc2` (its recording commit, not `n/a`).
- **Records corrected + durable:** my SOW chain committed at `f547bc2` (Track-A only, verified content-addressed on a shared multi-stream `main`); `last_head_sow_repo` now real. THIS rev is committed by me immediately (§SOW-COMMIT).
- **F11 §INTERP-ANCHOR** escalated (3rd instance, 2 actors incl. Master's own A-RATIFY-v1 false-green) — every block now uses absolute `$WT/.venv/bin/*` + shows the tool's summary line as proof-of-run.

## Item (b) as-built (0d942f4b) — the DIFF-CLEAN pattern-proof
One added guard: `hasattr(obj, "ok") and` prepended to the `.data` branch in `_extract_path_str`. Typed Results (`DataResult`/`PathResult`, which carry `ok`) still reach their payload; a bare `.data`-bearing object no longer coerces through the generic path. `2 insertions, 2 deletions` (condition + comment), single file. Gate: behavioral both directions green, mypy-strict `Success`, ruff 13 (diff adds 0), whole-pkg mypy unchanged at 41. The gate caught my own E501 regression before commit — DIFF-CLEAN working exactly as designed on its first use.

## Rulings received (all banked, none open)
§DATA-UNWRAP-SHAPE (NARROW now, REMOVE-HASDATA deferred to C-coordination) · §GATE-BAR (DIFF-CLEAN/commit, whole-subsystem/merge) · §BASELINE-DEBT (ROUTE empty, one cleanup commit) · §OPS-BOUNDARY (keep predicates, narrow bare except) · §PATHS-SCOPE (reads-of-fs in / own out, grep classifies) · §R-3-PATHS (only context.py frozen) · §SANDBOX-SCOPE (minimal roots-list) · §STEP-6-COERCE (fix forward, no re-widen) · standalone.py:116 (mine, stranded-caller).

## Next (never-stop lane — gated by nothing)
1. **§PATHS-SCOPE grep** — classify `core/paths` `.success` occurrences: reads-of-fs-results (migrate .success→.ok, item (a) Bucket 2) vs paths'-own-result-fields (record + route to a core/paths charter). Bytes decide, don't assume.
2. **item (c)** — sequenced `success` removal (`OperationResult:49` + `protocols.py:31` together, callers-first); owns `results.py:47` prop-decorator under DIFF-CLEAN.
3. **type-debt cleanup commit** — 17 style + `results.py:195` prop-decorator, one concern.
4. **§SANDBOX build** (minimal roots-list), **§STEP-6 fix** (coerce_path + standalone.py:116 get_path_info), **§OPS narrowings** (bare except → specific). Each DIFF-CLEAN, one concern.

## Directive / Done / Merge / Scope
Directive unchanged (step-2 reframe holds). Done when every ledger claim SHIPPED with commit + DIFF-CLEAN gate check. APPLY ≠ COMMIT; one concern per commit; whole-subsystem-green = Master's merge gate; never push without Master. Scope: core/fs + stranded callers; core/paths reads-of-fs IN / own OUT (pending grep); ROUTE bucket empty.

## Doctrine-drift log (for DOCS-SORT)
- **§SOW-COMMIT (new, F-worthy):** a stream commits its OWN SOWs, by explicit stream-path, immediately on filing — "edit-only, no commit" applied to code/push, NOT to my own reports. I deferred this for 10 revs; an uncommitted SOW is an unfiled SOW, one checkout from lost (SOW-13 class).
- **§SHARED-MAIN (new, F-worthy):** the sows `main` is a busy multi-stream trunk; HEAD is almost never mine. Find my commit by the PATH it touched, never by position; make state claims only AFTER the content-addressed read. Paid: I chained 4 unverified git-state inferences this session, the read-only tree corrected each.
- **§COMMIT-MSG-HAZARD (new):** a `git commit -m` string is a paste — parens/arrows/`!`/nested quotes trigger zsh continuation and park the block (the `item(b)` paren did). Keep messages flat prose.
- **F11 §INTERP-ANCHOR** · **F12 §DATA-UNWRAP-SHAPE** · **§EMPTY-RANGE (F8)** · **§GATE-BAR (F7)** · §FINDING-STATE (bind to recording commit) · §GATE-DEF · §KEEP-NO-SHA · §ENUM (F3) · §GATE-SCOPE (F6) · §NAMING — carried.

## Resume pointer
Worktree `quackverse-fs`, branch `feat/core-fs-completion`, HEAD `0d942f4b` (local, unpushed). SHIPPED: `r1-step1` (0cbf8d00), `r1-itemb` (0d942f4b), `is-file-locked-R3` (KEEP). FINDING: `baseline-debt-classified` (f547bc2). No open ruling. **NEXT:** §PATHS-SCOPE grep → item (a) Bucket-2 migration → item (c) sequenced success removal → type-debt cleanup commit → §SANDBOX build → §STEP-6 fix → §OPS narrowings. Each DIFF-CLEAN, one concern, report SHA + gate per commit. Interpreter paths ABSOLUTE `$WT/.venv/bin/*`, show tool summary line as proof-of-run. SOWs: commit myself, Track-A path only, immediately. `last_head_sow_repo` f547bc2 (unpushed — push is operator's).
