---
sow: quackverse-track-A
n: 29
predecessor: quackverse-track-A-SOW-28-tracka-core-fs-completion.md
legacy_name: SOW-TrackA-core-fs-completion-Rev7.md
project: quackverse
corpus: org
rev: 7
created: 2026-07-09
updated: 2026-07-11
supersedes: 6
status: SUPERSEDED  # SUPERSEDED-BY SOW-TrackA-core-fs-completion-Rev8.md (2026-07-11)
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
    check: "rg -n 'obj, \"success\"' quack-core/src/quack_core/core/fs/normalize.py → 0 (redundant .success branch removed); behavioral (ran green at 0cbf8d00): _extract_path_str(obj with ok=False) still raises ValueError via the .ok branch, _extract_path_str('/tmp/x')=='/tmp/x'; mypy -m quack_core.core.fs.normalize → clean"
  - claim: result-contract-universalized-R1
    state: PROGRESS
    commit: pending
    check: "UMBRELLA (not one commit). Done when: (a) all core/fs *Result .success READS migrated .success→.ok [Bucket 2, BLOCKED on §PATHS-SCOPE]; (b) generic HasData/.data-unwrap removed from _extract_path_str, DataResult.data KEPT [in flight, core/fs-only]; (c) OperationResult:49 + protocols.py:31 BaseResult `success` removed TOGETHER, callers-first [§R-1-SEQ; endpoint CLEAR — external-BaseResult-impl grep empty]. Green: rg 'def success' results.py protocols.py → 0; ReadResult(ok=True,content='x').ok and .content=='x' and not hasattr('data')"
  - claim: stranded-callers-forward
    state: DRAFT
    commit: pending
    check: "./.venv/bin/python -c 'from quack_core.integrations.llms import create_integration as c; assert c().initialize().success is True' → exit 0 (baseline False: standalone has no coerce_path — fix routes integrations/core/base.py through FileSystemService, NO facade re-widen); AND runner run_on_file on a fixture → exit 0 AND writes output/<stem>.<run_id>.json AND grep -c Traceback stderr → 0"
  - claim: allowed-roots-sandbox-R2
    state: DRAFT
    commit: pending
    check: "pytest tests/test_fs/test_suite.py -k 'test_path_escape_with_dotdot_blocked or test_absolute_path_outside_basedir_blocked or test_absolute_path_allowed_with_unsafe_flag' → green; PLUS a NEW per-instance allowed-roots-LIST case — step-7 shape: ctor is single base_dir today (service/base.py:33); extend to roots LIST, is_relative_to(root.resolve()) for ANY root, delete the allow_absolute path"
  - claim: is-file-locked-resolved-R3
    state: SHIPPED
    commit: "n/a — R-3-A KEEP, no code change"
    check: "rg -n '_is_file_locked' quack-core/src/quack_core/core/fs/service/utility_operations.py → line 335 present (live caller ⇒ KEEP per R-3-A; if this ever returns empty the KEEP basis is gone and R-3 reopens)"
  - claim: service-contract-documented
    state: DRAFT
    commit: pending
    check: "test -f quack-core/src/quack_core/core/fs/SERVICE-CONTRACT.md AND grep -q 'never raises' quack-core/src/quack_core/core/fs/SERVICE-CONTRACT.md → public FileSystemService contract WRITTEN at proposed path (not reverse-engineered)"
---
# SOW — Track A: core/fs Completion (Rev 7 — first R-1 commit SHIPPED; .success callers classified; paths scope escalated)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-11 · **Status:** `RULING-REQUESTED` (first R-1 commit landed; Bucket-2 `.success` migration blocked on two paths rulings; generic-`.data`-unwrap removal proceeding in parallel)

> **30-second orient.** All three R-1 forks ruled KEEP-the-live-shape (banked). First R-1 commit **`0cbf8d00`** SHIPPED — the pattern-proof (anchored edit, behavioral check green, mypy clean, one concern). The `.success`-caller enumeration split into **3 buckets**: leave (IntegrationResult/CapabilityStatus — not R-1's hierarchy), migrate (core/paths reads core/fs Results), and a scope question — `core/paths` is a heavy legit consumer of the KEEP-ruled `DataResult.data`, and R-3 froze *part* of `paths`. Two rulings needed (§PATHS-SCOPE, §R-3-PATHS) before I migrate Bucket 2. Meanwhile the generic-`.data`-unwrap removal (core/fs-only, no paths dep) proceeds — never idle.

## What changed from Rev 6
- **R-1 forks RULED (banked):** §FORK-A keep `DataResult.data`; §FORK-B keep `FindResult.files`/`directories`; §R-1-SEQ sequence confirmed. Live shape wins over the interview's guessed field names.
- **First R-1 commit `0cbf8d00` SHIPPED** — `r1-step1-success-branch-normalize`. Dropped the redundant `.success` `elif` in `_extract_path_str` (`normalize.py`); `.ok` is checked first and canonical, every `*Result` computes `.success` from `.ok`, so the branch could never fire on a Result `.ok` didn't already catch. `1 file changed, 2 deletions`; behavioral check green; mypy clean; no pre-commit hook present (repo-wide gate did not fire).
- **`.success` callers enumerated + classified (A4-R1-callers)** → 3 buckets below.
- **§R-1-SEQ endpoint half-cleared:** external-`BaseResult`-implementer grep came back **empty** — nothing outside `core/fs/protocols.py` implements `BaseResult`, so the sequenced `success` removal breaks no external implementer.
- **R-3 ledger line updated** to Master's evidence-grep check form (falsifiable, not `none`).
- **Sandbox R-2 shape resolved (A4-STEP3/2b):** enforcement is `coerce_path` (`normalize.py:66`) with a single `base_dir` + `allow_absolute`; service ctor takes one `base_dir` (`base.py:33`). R-2's allowed-roots-LIST is genuine new shape at step 7; node-ids pinned in the ledger.
- **§15 identity block carried; `last_head_work_repo` → `0cbf8d00`** (local, unpushed — never push without Master).

## First commit record — `0cbf8d00` (the pattern-proof)
Anchored, content-matched edit (not line-number); before/after truncation guard (166→164); replacement contains no `.success` (idempotent). Behavioral proof, not grep: a failed Result (`ok=False`, no `.success` attr) still raises `ValueError` via the `.ok` branch; `str`/`Path` still coerce. `mypy -m quack_core.core.fs.normalize` clean. The 13 ruff errors on the file are **pre-existing drift** (E501/I001/B904/W292/ANN401/C901) — none at the edit site; `git diff --stat` = 2 deletions only; they resolve when step 5 rewrites this file (§FORMAT-ROUTE, not smuggled into a behavior commit).

## The three-bucket `.success` classification (byte-grounded, A4-R1-callers)
**Bucket 1 — LEAVE (not R-1's hierarchy, Master-ruled).** `CapabilityStatus.success` (enum member — `contracts/`, `env_init.py:203,209`, `envelopes/result.py`) and `IntegrationResult.success` (the whole `integrations/` tree — pandoc, google, github, llms, `integrations/core/base.py`). A blind `.success`→`.ok` sweep would corrupt these; the classification is load-bearing.
**Bucket 2 — MIGRATE (core/fs `*Result` consumers).** `core/paths/_internal/utils.py` (10 reads), `core/paths/_internal/resolver.py` (8), `core/paths/service.py` (3) — read `.success` off core/fs Results; real `.success`→`.ok` targets. **BLOCKED on §PATHS-SCOPE.**
**Bucket 3 — CONFIRMS the KEEP.** Every Bucket-2 read is the paired idiom `res.success and res.data`, where `.data` is `DataResult.data` — the field §FORK-A ruled KEEP. `core/paths` is a heavy legitimate consumer of it; the KEEP was right, and a rename would have broken ~18 call-sites.

> ## RULINGS REQUESTED (Master directs — Bucket-2 migration blocked on both)
> **§PATHS-SCOPE — is `core/paths/*` in Track A's remit?** My scope is "core/fs + its stranded callers ONLY." `core/paths` reads core/fs Results → its `.success` reads ARE stranded callers of my contract change (in-scope-as-callers). But `core/paths` is a sibling subsystem with its own `_internal`, and R-3 named a piece of it a KEEP-stub. **My lean:** migrate ONLY the `.success`→`.ok` token in `core/paths` (they consume my contract — that's the definition of a stranded caller), touching nothing else in those files (no paths-logic refactor). **Alternative:** rule `core/paths` out-of-scope → its own stream; then R-1 step-1 can't complete until that stream runs, and `success` can't leave `OperationResult`/`BaseResult` — which reopens the §R-1-SEQ endpoint.
> **§R-3-PATHS — what does R-3's `paths` KEEP-stub cover?** R-3's landmine list froze `paths/_internal/context.py` as a KEEP-stub. The bytes show only `context.py` is stub-like; `utils.py`/`resolver.py` are ~18 live `.success/.data` call-sites of real routing logic. **Need the boundary** before I edit anything under `core/paths/_internal/` — I will not touch a frozen zone on my own read.

## What proceeds WITHOUT waiting (the never-stop lane)
- **Generic-`.data`-unwrap removal from `_extract_path_str`** — R-1 item (b), entirely within `core/fs`, no `core/paths` dependency. Removes the `HasData`/`normalize.py:49-56` unwrap that reaches `.data` off arbitrary objects; KEEPS `DataResult.data` (typed payload). Anchored edit + behavioral check, same discipline as `0cbf8d00`. (Note for Stream C's linter: the removed thing is the generic-unwrap access pattern, NOT the `DataResult.data` field — flag to Master if C's linter reds a legit `DataResult.data` read.)
- **Step 6** (`coerce_path` stranded caller — `standalone` symbol) queued; **step 7** sandbox (node-ids pinned, single-`base_dir`→roots-LIST shape known) queued.

## Directive (byte-anchored; Bucket reality folded in)
1. `fs/ARCHITECTURE.md` vs bytes. 2. Types already conform — no per-type field migration. 3. Sandbox recon DONE (single base_dir today; roots-LIST is step-7). 4. Outward migration `_internal`→`_ops`→`service`. 5. R-1: (a) `.success`→`.ok` reads [Bucket 2 blocked on §PATHS-SCOPE; Bucket 1 left], (b) generic-`.data`-unwrap removal [in flight], (c) sequenced `success` removal from `OperationResult:49`+`BaseResult` together, callers-first [endpoint clear]. 6. Stranded callers forward (`integrations/core/base.py`→`FileSystemService` for `coerce_path`). 7. Allowed-roots-LIST sandbox per R-2.

## Banked rulings (R-1/R-2/R-3) — confirmed against bytes
R-1 direction held (ok canonical, kill generic `.data` bag, typed named payloads); the two guessed field names discarded for live shapes (§FORK-A/B). R-2 = resolve-then-check, per-instance roots LIST, never `allow_absolute=True`. R-3 = KEEP `_is_file_locked` (SHIPPED), KEEP `fs/utils` re-export + `paths/_internal/context.py` stub + `expand_user_vars`, DELETE `_normalize_fs_result`.

## Done when
Every ledger claim SHIPPED with commit + check. APPLY ≠ COMMIT; one concern per commit; scoped core/fs behavioral checks are the working proof; repo-wide `verify-full` green = MERGE gate (depends on §FORMAT-ROUTE — Master's sequencing); never push without Master.

## Merge / Scope
Finish-line stream; Master coordinates `feat/7`→`main` on green. core/fs + stranded callers ONLY. 185 foreign reformats + `examples/` parse error recorded as findings, touched by no one on Track A. `core/paths` scope pending §PATHS-SCOPE.

## Doctrine-drift log (for DOCS-SORT)
- **§INTERP-ANCHOR (new):** an interpreter/tool invoked by a cwd-relative path (`./.venv/bin/python`) is an unanchored block exactly like a bare `cd` — it silently means a different thing in every subdir (paid: A4-R1c1 no-op'd in the `quack-core/` subdir where `./.venv` didn't exist; caught by the guards, zero harm). Fix banked: derive `$WT`-absolute interpreter paths in every code block. Candidate §2/§15 addition — anchor the interpreter, not just the `cd`.
- **§KEEP-NO-SHA (RULED, sharpened):** ruling-resolved claims ship `commit: "n/a — <ruling>"` + an evidence-grep check (not `none`) — falsifiable-by-construction even with no code. R-3 line now in this form.
- **§ENUM (RULED, F3)** · **§GATE-SCOPE (RULED, F6)** · **§NAMING (minor)** — carried.

## Resume pointer (fresh Claude or next block)
Worktree `quackverse-fs`, branch `feat/core-fs-completion`, HEAD `0cbf8d00` (local, unpushed). SHIPPED: `r1-step1` (0cbf8d00), `is-file-locked-R3` (KEEP). **BLOCKED:** Bucket-2 `.success`→`.ok` in `core/paths` on §PATHS-SCOPE + §R-3-PATHS. **PROCEEDING:** generic-`.data`-unwrap removal in `_extract_path_str` (core/fs-only). THEN: sequenced `success` removal (endpoint clear), step 6 `coerce_path`, step 7 roots-LIST sandbox (node-ids pinned). All checks in `work_worktree`; SOWs to `.../sovereignagents-sows/quackverse/track-a`. Interpreter paths: absolute `$WT/.venv/bin/*`, never `./.venv`.
