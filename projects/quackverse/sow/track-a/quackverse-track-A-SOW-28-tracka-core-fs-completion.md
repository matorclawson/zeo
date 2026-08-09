---
sow: quackverse-track-A
n: 28
predecessor: quackverse-track-A-SOW-27-tracka-core-fs-completion.md
legacy_name: SOW-TrackA-core-fs-completion-Rev6.md
project: quackverse
corpus: org
rev: 6
created: 2026-07-09
updated: 2026-07-10
supersedes: 5
status: SUPERSEDED  # SUPERSEDED-BY SOW-TrackA-core-fs-completion-Rev7.md (2026-07-11)
lifecycle: ESCALATION
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs
branch: feat/core-fs-completion
last_host: riverar
last_head_work_repo: a0797158
last_head_sow_repo: pending-operator-reorg-commit
ledger:
  - claim: result-contract-universalized-R1
    state: RULING-REQUESTED
    commit: pending
    check: "R-1 is NOT per-type field migration — all 8 *Result already are ok + one named field, no .data bag (Rev6 read A4-STEP2). Real R-1 = (1) remove OperationResult:49 `success` computed-property AND protocols.py:31 BaseResult `success` TOGETHER, after callers move .success→.ok (§R-1-SEQ); (2) remove the HasData/normalize.py:51-56 generic .data-unwrap, KEEP DataResult.data typed payload; (3) two shape forks §R-1-FORK-A/B. BLOCKED on the forks. Green when: rg -n 'success' results.py protocols.py → 0 model/protocol decls; rg -n '\\.data\\b' normalize.py → 0; ./.venv/bin/python -c 'from quack_core.core.fs.results import ReadResult; r=ReadResult(ok=True,content=\"x\"); assert r.ok and r.content==\"x\" and not hasattr(r,\"data\")' → exit 0"
  - claim: stranded-callers-forward
    state: DRAFT
    commit: pending
    check: "./.venv/bin/python -c 'from quack_core.integrations.llms import create_integration as c; assert c().initialize().success is True' → exit 0 (baseline False: standalone has no coerce_path — fix routes integrations/core/base.py through FileSystemService, NO facade re-widen); AND runner run_on_file on a fixture → exit 0 AND writes output/<stem>.<run_id>.json AND grep -c Traceback stderr → 0"
  - claim: allowed-roots-sandbox-R2
    state: DRAFT
    commit: pending
    check: "pytest <sandbox-contract-test node-id — being resolved this rev, A4-STEP3 recon> → external designated root ACCEPTED, symlink-escape DENIED (raises QuackPathEscapeError), allow_absolute never the escape → green"
  - claim: is-file-locked-resolved-R3
    state: SHIPPED
    commit: "n/a — R-3-A KEEP, no code change"
    check: "none — Master ruling R-3-A: KEEP; one live caller at service/utility_operations.py:335, deletion is out-of-scope behavior change"
  - claim: service-contract-documented
    state: DRAFT
    commit: pending
    check: "test -f quack-core/src/quack_core/core/fs/SERVICE-CONTRACT.md AND grep -q 'never raises' quack-core/src/quack_core/core/fs/SERVICE-CONTRACT.md → public FileSystemService contract WRITTEN at proposed path (not reverse-engineered)"
---
# SOW — Track A: core/fs Completion (Rev 6 — R-3 shipped KEEP; step-2 read reframes R-1; two forks escalated)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-10 · **Status:** `RULING-REQUESTED` (R-1 blocked on two shape forks + a sequencing confirm; R-3 SHIPPED; sandbox recon proceeding in parallel)

> **30-second orient.** R-3 ruled KEEP → `is-file-locked-resolved-R3` SHIPPED (no code change). Directive step 2 read `results.py` in full and it **reframes R-1**: the 8 `*Result` types are already contract-conformant, so there is NO per-type field migration; the real R-1 work is three items, two of which are shape forks that contradict R-1's banked field list and one is a protocol-bound removal sequence — all three escalated below. Meanwhile I am NOT idle: directive step 3 (sandbox recon + pytest node-id) runs in parallel, gated by nothing. Migration of R-1 callers resumes the instant the forks are ruled.

## What changed from Rev 5
- **§R-3 RULED KEEP (R-3-A)** → `is-file-locked-resolved-R3` flipped `RULING-REQUESTED` → `SHIPPED`. One live caller at `service/utility_operations.py:335`; deletion is out-of-scope behavior change. No code touched. (Schema edge case flagged for DOCS-SORT below — a KEEP-ruling produces no commit SHA.)
- **§15 identity block ADOPTED** (Master's directive — caught up to B/C). `code_repo:` retired in favor of `sow_repo`/`work_repo`/worktrees/`last_head_*`. All ledger checks run in `work_worktree`.
- **Directive step 2 read done (A4-STEP2)** — full `results.py` (198 ln) + `protocols.py`. Reframe + two contradictions + one coupling, below.
- **§FORMAT-ROUTE / §GATE-SCOPE ruled (banked):** 41 core/fs reformat through the migration rewrite (not a chore); 185 foreign + the `examples/` parse error routed away (Master routes the parse error → B or micro-stream); scoped core/fs behavioral checks are the working gate, repo-wide `verify-full` green is the merge gate.

## Step-2 read: R-1 is not what the banked list implied (byte-grounded, A4-STEP2)
`OperationResult` (results.py:28) already makes **`ok` canonical**; `success` (`:49`) is a `@computed_field @property` aliasing `ok` — the temp alias R-1 removes. All 8 subclasses already carry `ok` + one named domain field, no `.data` bag: `Bool(value)`, `Read(content)`, `Write(bytes_written)`, `FileInfo(exists/size/…)`, `DirectoryInfo(files/directories/totals)`, `Find(files/directories/total_matches/pattern)`, `Data(data/format)`, `Path(is_valid/is_absolute)`. **So "migrate each type's field" is a no-op — the types conform.** Real R-1 = three items:

**(i) `success` removal is protocol-bound.** `protocols.py:31 BaseResult` declares BOTH `ok: bool` and `success: Optional[bool]`, and `FsPathLike` (service-layer public input type) references `BaseResult`. Removing `success` from `OperationResult` without also removing it from `BaseResult` breaks protocol conformance → they come out together, as the LAST R-1 commit, after callers move `.success`→`.ok`.

**(ii) the "generic `.data` wrapper" R-1 deletes is NOT `DataResult.data`.** It's `HasData(Protocol){data: Any}` + the `normalize.py:51-56` unwrap that reaches `.data` off arbitrary objects. `DataResult.data` (:158) is a typed named payload — keep it. Lean: remove the generic unwrap (after checking who feeds `HasData` objects), keep `DataResult`.

**(iii) two live shapes contradict R-1's banked field list** → forks below.

> ## RULINGS REQUESTED (Master directs — R-1 caller work is blocked on these)
> **§R-1-FORK-A — `DataResult`.** Banked R-1 list says `DataResult(value)`. Live `DataResult` (:158) has `data: T | None` (+`format`, `schema_valid`), **no `value`**. Since `BoolResult(value)` in the list IS literally `value: bool`, the parentheticals name real fields, so this is a real mismatch. **Fork:** KEEP `data` (my lean — `HasData`, `normalize.py:51-56`, and callers all key on `.data`; renaming is a broad cosmetic rename, high blast radius) **vs** rename `data`→`value`.
> **§R-1-FORK-B — `FindResult`.** Banked list says `FindResult(matches)`. Live `FindResult` (:145) has `files`, `directories`, `total_matches`, `pattern`, `recursive` — **no `matches`**. **Fork:** KEEP `files`/`directories` (my lean — a real file/dir distinction a single `matches` would flatten) **vs** unify → `matches`.
> **§R-1-SEQ — confirm the `success` removal sequence** (item i): keep `success` now → migrate callers `.success`→`.ok` → remove from `OperationResult:49` AND `protocols.py:31 BaseResult` together as the last R-1 commit. Confirm, or rule a different order.
>
> My leans keep both live shapes (zero investigation — keeping is free). Only if you lean toward EITHER rename do I first grep the blast radius (`.success` callers, `HasData` feeders, `DataResult.data` / `FindResult.files` readers) before touching a line.

## What proceeds WITHOUT waiting (the never-stop lane)
- **Directive step 3 — sandbox recon, IN FLIGHT this rev (A4-STEP3):** grep the sandbox constructor (per-instance base_dir/roots per R-2), `allow_absolute`, `is_relative_to`, and resolve the `allowed-roots-sandbox-R2` pytest node-id. Gated by nothing.
- **`DirectoryInfoResult` verdict (Master-requested):** FITS R-1 — inherits `ok`, named domain fields (`files`/`directories`/totals), no `.data`, no own `success`. `FindResult`-shaped (parallel lists), not `FileInfoResult`-shaped; migrates via the base change once the forks resolve.
- Step 6 (`coerce_path` fix, `standalone` symbol) queued; surfaced when reached.

## Directive (step 2 REFRAMED; rest unchanged in spirit)
1. `fs/ARCHITECTURE.md` vs live bytes. 2. **REFRAMED:** no per-type field migration (types conform); execute the three R-1 items (i success-seq, ii generic-.data-unwrap removal, iii forks) once ruled. 3. Sandbox recon (in flight). 4. Outward migration `_internal`→`_ops`→`service`. 5. Remove `OperationResult:49` `success` + `BaseResult` `success` (sequenced) + `_normalize_fs_result` + `normalize.py:51-56` `.data` reads. 6. Stranded callers forward (`integrations/core/base.py`→`FileSystemService` for `coerce_path`; `tool_runner.py`/`_build_error_manifest` read `.ok`+inline). 7. Allowed-roots sandbox per R-2.

## Done when
Every ledger claim SHIPPED with commit + check. APPLY ≠ COMMIT; one concern per commit; never push without Master. Repo-wide `verify-full` green = MERGE gate, depends on §FORMAT-ROUTE (foreign parse error) — not Track A's to make true; scoped core/fs behavioral checks are the working proof.

## Merge / Scope
Finish-line stream; Master coordinates `feat/7`→`main` on green. core/fs + stranded callers ONLY; 185 foreign reformats + `examples/` parse error recorded as findings, touched by no one on Track A.

## Doctrine-drift log (for DOCS-SORT)
- **§KEEP-NO-SHA (new):** a ledger claim resolved by a KEEP-ruling ships with no code commit — the keystone's "SHIPPED needs a commit SHA" has no SHA to bind. Represented honestly as `commit: "n/a — <ruling>, no code change"` + `check: none — <ruling>`. Recommend the schema bless a `ruling:`/`n/a` commit form for ruling-resolved claims.
- **§ENUM (RULED):** skill `lifecycle` enum stale vs §14; DOCS-SORT F3.
- **§GATE-SCOPE (RULED, F6):** per-stream gate scoped to the change vs repo-wide; 2nd independent instance (Python), convergence with §10 (TS).
- **§NAMING (minor):** skill filename rule (`<STREAM>-SOW-<NN>-<slug>`, no -RevN) diverges from this live chain (`…-RevN.md`); matched the chain for walkability; flag to reconcile.

## Resume pointer (fresh Claude or next block)
Worktree `quackverse-fs` @ `a0797158`, branch `feat/core-fs-completion`, clean. R-3 SHIPPED (KEEP). **BLOCKED:** R-1 caller work on §R-1-FORK-A/B + §R-1-SEQ. **PROCEEDING:** step-3 sandbox recon (A4-STEP3). On the fork rulings: first real R-1 commit = smaller of {callers `.success`→`.ok`, normalize `.data`-unwrap removal}, landed with its green behavioral check and reported before the rest. Then run the base success-removal (sequenced, protocol together), then step 6 (`coerce_path`), then step 7 sandbox. All checks in `work_worktree`; SOWs to `.../sovereignagents-sows/quackverse/track-a`.
