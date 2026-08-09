---
sow: quackverse-track-A
n: 27
predecessor: quackverse-track-A-SOW-26-tracka-core-fs-completion.md
legacy_name: SOW-TrackA-core-fs-completion-Rev5.md
project: quackverse
corpus: org
rev: 5
created: 2026-07-09
updated: 2026-07-10
supersedes: 4
status: SUPERSEDED  # SUPERSEDED-BY SOW-TrackA-core-fs-completion-Rev6.md (2026-07-10)
lifecycle: RECON
issue_first: true
code_repo: "ducktyper-ai/quackverse @ feat/core-fs-completion — work_worktree /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs; base last_head a0797158 (verified at boot, A4-BOOT-2); last_host riverar. ALL ledger checks run in THIS code worktree, NOT the sows repo. (sow_repo durability: the sows-repo reorg commit is operator-owned / in-flight — verify origin/main contains Rev5 after that commit.)"
ledger:
  - claim: result-contract-universalized-R1
    state: DRAFT
    commit: pending
    check: "./.venv/bin/python -c 'from quack_core.core.fs.results import ReadResult; r=ReadResult(ok=True, content=\"x\"); assert r.content==\"x\" and not hasattr(r,\"data\")' → exit 0 (behavioral PRIMARY); AND rg -n 'def success' quack-core/src/quack_core/core/fs/results.py → 0 (the OperationResult:49 property removed from models post-migration; alias only DURING); AND rg -n '\\.data\\b' quack-core/src/quack_core/core/fs/normalize.py → 0 (the :51-56 wrapper reads gone)"
  - claim: stranded-callers-forward
    state: DRAFT
    commit: pending
    check: "./.venv/bin/python -c 'from quack_core.integrations.llms import create_integration as c; assert c().initialize().success is True' → exit 0 (baseline is False: 'standalone has no attribute coerce_path' — fix routes integrations/core/base.py through FileSystemService, NO facade re-widen); AND runner run_on_file on a fixture → exit 0 AND writes output/<stem>.<run_id>.json AND grep -c Traceback on captured stderr → 0"
  - claim: allowed-roots-sandbox-R2
    state: DRAFT
    commit: pending
    check: "pytest <sandbox-contract-test node-id — resolved at directive step 3 recon> → external designated root ACCEPTED, symlink-escape DENIED (raises QuackPathEscapeError), allow_absolute never the escape path → green"
  - claim: is-file-locked-resolved-R3
    state: RULING-REQUESTED
    commit: pending
    check: "none — Master ruling pending (§R-3). Caller list surfaced (Rev5 recon): def _internal/file_info.py:46; re-export+wrapper _ops/utility_ops.py:17,53-54; ONE live caller service/utility_operations.py:335. Lean KEEP (live caller; delete = behavior change beyond migration). Do NOT touch until ruled."
  - claim: service-contract-documented
    state: DRAFT
    commit: pending
    check: "test -f quack-core/src/quack_core/core/fs/SERVICE-CONTRACT.md AND grep -q 'never raises' quack-core/src/quack_core/core/fs/SERVICE-CONTRACT.md → public FileSystemService contract WRITTEN at the proposed path (not reverse-engineered from bytes)"
---
# SOW — Track A: core/fs Completion (Rev 5 — boot + baseline + recon done; premise CONFIRMED, format-red partly in-scope)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-10 · **Status:** `PROGRESS` (boot + recon complete; migration steps 1–5 queued; one line blocks on §R-3 ruling)

> **30-second orient.** Boot done — worktree `quackverse-fs` @ `a0797158`, clean. Baseline `make verify-full` = RED at stage-1 `format-check` (rc 2), which MASKED the predicted surface. Recon read past the mask: SOW premise CONFIRMED, R-1 scope resolved on live bytes, §R-3 caller list surfaced, one earlier lean of mine corrected. Three rulings requested. Migration proceeds on `core/fs`; only §R-3 holds. Resume pointer at the bottom.

## What changed from Rev 4
- **Boot executed (§1):** worktree provisioned (A4-BOOT-2, base `a0797158` asserted), `make env` + `make install-quackcore` green, `import quack_core` resolved from worktree source (A4-BOOT-3/4).
- **Baseline captured (A4-BOOT-6):** `make verify-full` rc 2, RED at `format-check` — NOT at the SOW's predicted integration-init + runner surface. The composite gate short-circuited at stage 1 before reaching Track A's surface.
- **Recon executed (A4-RECON-1):** findings F-A … F-D below, byte-grounded.
- **§ENUM reasoning CORRECTED per Master's ruling.** My Rev 4 note implied `lifecycle: DECISION-RECORD` "fails §14" — it does **not**; `DECISION-RECORD` is a valid §14 value. `DESIGN-MEMO` was the right call on **genre accuracy** (this charter *banks* R-1/R-2/R-3, it doesn't *decide* them), not on §14-conformance. Master ruled §14 authoritative over the stale skill `lifecycle` enum; DOCS-SORT carries the reconciliation (F3). (This rev's lifecycle is `RECON` — it records recon.)

> ## SELF-CORRECTION (named, not buried)
> In my prior relay report I leaned: *"the format-check red is FOREIGN to core/fs (0 core/fs files) — route it away."* **The bytes falsified that.** Recon Q1: **41 of 226** reformat targets are `core/fs` — all of `_internal/`, all of `_ops/`, all of `service/`, plus `results.py`, `normalize.py`, `exceptions.py`, `protocols.py`, `plugin.py`, `utils/`. Those are squarely my scope. **Corrected position:** the format-check red *splits* — 41 in-scope (they reformat as the migration rewrites those very files) + 185 foreign + 1 foreign parse error. I retract "route it all away"; I keep that only for the 185 foreign files + the parse error. The "0 => foreign" line in my recon script was a hypothesis, and it was wrong.

## Recon findings (byte-grounded — A4-RECON-1)
**F-A · the format-check red splits by owner.** 226 total reformat targets. **41 under `core/fs`** — in-scope; they reformat as directive steps 4–6 rewrite them (formatting them is a side-effect of the migration, not scope creep). **185 foreign** — test suites, http, pandoc, google, paths; untouched by Track A. **1 foreign parse error** — `examples/http_adapter_usage.py:50:9` is YAML-inside-a-docstring in a `.py` file (a mis-extensioned config sample, never valid Python); this is the hard-error that keeps repo-wide `format-check` red, and it is the critical-path foreign item. None of the 185+1 is `core/fs`.

**F-B · SOW premise CONFIRMED, sharper than written.** Q3: `create_integration().initialize()` returns `.success = False`, error = `module 'quack_core.core.fs.service.standalone' has no attribute 'coerce_path'`. The stranded caller reaches into `core/fs/service/standalone` for a `coerce_path` symbol the outward migration removed — precisely directive step 6. Merge-first stays CLOSED. `.success` is still present and returns `False` — the R-1 deprecation alias behaving as designed DURING migration.

**F-C · R-1 scope resolved on live bytes.** `results.py`: base `OperationResult` (:28) carries the `def success` property at **:49** (the property R-1 deletes from models; alias only during migration). Eight concrete subclasses: `Bool` (:58), `Read` (:66), `Write` (:100), `FileInfo` (:111), `DirectoryInfo` (:130), `Find` (:145), `Data` (:158), `Path` (:172). R-1's named-field list enumerates seven — **`DirectoryInfoResult` (:130) is the one NOT listed**; grep its field and, per R-1, escalate rather than force if it contradicts. The generic `.data` wrapper reads live at `normalize.py:51-56` (what R-1 removes). No type contradicts R-1 on its face; scope is executable.

**F-D · §R-3 caller list.** `_is_file_locked`: **def** `_internal/file_info.py:46`; **re-export + method wrapper** `_ops/utility_ops.py:17` (import) and `:53-54` (`self._is_file_locked(path) → _is_file_locked(path)`); **one live caller** `service/utility_operations.py:335` (`l = self.operations._is_file_locked(norm_path)`). Not dead — one live service-layer consumer.

> ## RULINGS REQUESTED (Master directs)
> **§R-3 — `_is_file_locked` keep vs delete.** One live caller (F-D). My lean: **KEEP** — deleting forces rewriting the logic `service/utility_operations.py:335`'s `l` gates, which is behavior change beyond the migration's remit. Held at `RULING-REQUESTED`; untouched until you rule. (Want the `:335` surrounding context before ruling? I'll pull it in one read-only block.)
> **§FORMAT-ROUTE — the 185 foreign reformats + the `examples/` parse error.** Not `core/fs`, not mine (§7 circle-of-control; a repo-wide reformat is a large collision-prone diff you sequence against B and C). The `examples/http_adapter_usage.py` parse error is the repo-wide `format-check` blocker → critical-path. Route to hygiene / operator. I reformat ONLY the 41 in-scope files, and only as the migration rewrites them.
> **§GATE-SCOPE — confirm the scoped working-gate.** While the foreign format-red stands, I verify Track A against its `core/fs` behavioral ledger checks (built narrow for exactly this, per DOCS-SORT SOW-13), NOT repo-wide `verify-full` green. Repo-wide green becomes a MERGE-gate dependent on §FORMAT-ROUTE landing. Same class as §10's open "scope the per-stream gate to the change" question — this is a 2nd instance, now in the Python repo; flagged for DOCS-SORT.

## Directive (unchanged in spirit from Rev 4; now byte-anchored by recon)
1. Read `fs/ARCHITECTURE.md` against live bytes; confirm it still matches the branch.
2. Grep each of the **8** `*Result` types' live shape (`results.py:28-172`); move each to the R-1 contract. `DirectoryInfoResult` is R-1-unlisted → grep-before-touch, escalate on contradiction.
3. Recon the sandbox constructor (per-instance base_dir/roots per R-2); size the sandbox task from bytes; resolve the pytest node-id for the `allowed-roots-sandbox-R2` check.
4. Finish the outward migration: `_internal` (settled) → `_ops` (stop it catching/returning Results; raise; `exists()`→bool predicates and batch ops may legitimately return values) → `service` (only adapter).
5. Universalize the result contract per R-1; delete the `OperationResult:49` `success` property from models; delete `_normalize_fs_result`; remove the `normalize.py:51-56` `.data` reads.
6. Fix stranded callers FORWARD: `integrations/core/base.py` routes through `FileSystemService` for the missing `coerce_path` (do NOT re-widen the facade / re-export `coerce_path`; genuine normalizers import the normalize module per D12); `tool_runner.py` + `_build_error_manifest` read `.ok` + inline.
7. Implement allowed-roots sandbox per R-2 (resolve-then-check; per-instance; never `allow_absolute=True`).

## Banked rulings (R-1/R-2/R-3) — unchanged, now confirmed executable against bytes
**R-1:** `ok` canonical on every `*Result`; delete `.success` from models (temp alias during migration); delete the generic `.data` wrapper; each domain result keeps ONE named field. Escalate a type that contradicts, don't force. **R-2:** resolve-then-check; accept iff `resolved.is_relative_to(root.resolve())` for any allowed root; per-instance roots; allowed-roots LIST; never `allow_absolute=True`. **R-3:** KEEP `fs/utils` re-export, `paths/_internal/context.py` stub, `expand_user_vars`; DELETE `_normalize_fs_result`; `_is_file_locked` UNCERTAIN → §R-3 ruling.

## Done when
Every ledger claim reaches `SHIPPED` with a real `commit` + its specific check passing. **APPLY ≠ COMMIT** — prove in the worktree, gate green on the scoped `core/fs` checks, commit one concern at a time; never push without Master. **DoD note:** repo-wide `make verify-full` green is a MERGE-gate that depends on §FORMAT-ROUTE landing (the foreign `examples/` parse error + 185 reformats) — not achievable by Track A alone; the scoped `core/fs` behavioral checks are the working proof.

## Merge / Scope
Finish-line stream; on green Master coordinates `feat/7` → `main`. `core/fs` + its stranded callers ONLY; record any other wart (§6), fix nothing else. Standing ASK-MASTER: §R-3.

## Doctrine-drift log (for DOCS-SORT)
- **§ENUM (RULED):** skill `lifecycle` enum stale vs §14; §14 authoritative; DOCS-SORT F3.
- **§GATE-SCOPE (open):** repo-wide gate vs change-scoped gate — 2nd instance (now Python), see §10's open question.
- **§NAMING (minor, new):** the skill's canonical filename rule (`<STREAM>-SOW-<NN>-<slug>.md`, NO `-RevN` suffix, rev in frontmatter) DIVERGES from this live chain's `SOW-TrackA-core-fs-completion-RevN.md`. I matched the chain for walkability (Rev 1–4 exist in that form; switching schemes mid-chain breaks it). Flag for reconciliation — don't unilaterally switch.

## Resume pointer (fresh Claude or next block)
Worktree `quackverse-fs` @ `a0797158`, branch `feat/core-fs-completion`, clean. Recon complete (A4-RECON-1). **NEXT** (on Master's read): directive step 2 — grep each of the 8 `*Result` types' live shape in `results.py`, migrate to R-1 contract, report the first-migrated type + its green behavioral check before continuing down the list. Step 6's fix is teed against `standalone`'s missing `coerce_path` (route `integrations/core/base.py` through `FileSystemService`). **ONLY §R-3 blocks** — do not touch `_is_file_locked`. §FORMAT-ROUTE + §GATE-SCOPE await direction. All ledger checks run in the code worktree; SOWs file to `.../sovereignagents-sows/quackverse/track-a`.
