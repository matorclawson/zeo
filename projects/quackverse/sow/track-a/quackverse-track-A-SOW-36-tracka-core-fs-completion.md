---
sow: quackverse-track-A
n: 36
predecessor: quackverse-track-A-SOW-35-tracka-core-fs-completion.md
legacy_name: SOW-TrackA-core-fs-completion-Rev14.md
project: quackverse
corpus: org
rev: 14
created: 2026-07-09
updated: 2026-07-11
supersedes: 13
status: SUPERSEDED  # SUPERSEDED-BY SOW-TrackA-core-fs-completion-Rev15.md (2026-07-11)
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs
branch: feat/core-fs-completion
last_host: riverar
last_head_work_repo: 3e34f8e3
last_head_sow_repo: fe5ed07
ledger:
  - claim: result-contract-universalized-R1
    state: BLOCKED
    commit: "93495e11 (removal) — INCOMPLETE"
    check: "WALKED BACK from SHIPPED (Rev 13 error). R-1 endpoint check was TOO NARROW: I grepped only core/fs/ + core/paths/_internal/ for .success and found 0, declaring universalized. TRUE audit (A4-step6-straggler): ~52 .success reads off core/fs result types remain LIVE across ~20 files (integrations pandoc/google/github/core, tools/mixins, core/paths/service.py, contracts). 93495e11 removed the .success property while these readers exist → each is a latent AttributeError; create_integration().initialize() dies at runtime on 'FileInfoResult has no attribute success'. R-1 NOT complete. Resolution pending §R1-COMPLETION-SCOPE."
  - claim: r1-completion-scope-audit
    state: FINDING
    commit: "n/a — recon A4-step6-straggler (read-only)"
    check: "grep -rn '\\.success\\b' src/quack_core/ | grep -v __pycache__ | grep -vE 'IntegrationResult|CapabilityStatus|PathInfo' → 52 reads / ~20 files. Families: integrations/pandoc (service 11, converter 3, operations 2), integrations/google (auth, mail, drive), integrations/github, integrations/core/base (10), tools/mixins/env_init, core/paths/service.py, contracts. Each read needs §ORIGIN-BIND: core/fs-result reads MIGRATE, IntegrationResult/CapabilityStatus/PathInfo reads STAY."
  - claim: r1-step1-success-branch-normalize
    state: SHIPPED
    commit: 0cbf8d00
    check: "mypy --strict normalize → Success; the .success-branch removal in _extract_path_str is sound and independent of the removal question"
  - claim: r1-itemb-data-unwrap-narrowed
    state: SHIPPED
    commit: 0d942f4b
    check: "behavioral both dirs + mypy Success + ruff 13; .data unwrap ok-gated; sound and independent"
  - claim: r1-itema-paths-success-reads-migrated
    state: SHIPPED
    commit: 901c4905
    check: "17 .success→.ok reads in paths/_internal migrated correctly; these ARE done — part of the (incomplete) consumer migration, not wrong"
  - claim: r1-itemc-success-alias-removed
    state: BLOCKED
    commit: 93495e11
    check: "PREMATURE. Removed OperationResult.success + BaseResult.success while ~20 consumer files still read .success. The removal is DIFF-CLEAN in its own 2 files but strands ~52 downstream readers. Pending §R1-COMPLETION-SCOPE: keep (MIGRATE-FORWARD sweep) vs revert (KEEP-ALIAS until consumers migrated)."
  - claim: step6-fix1-coerce-path-repoint
    state: HELD
    commit: "uncommitted (working tree M base.py)"
    check: "repointed 11 standalone.coerce_path/_str calls → normalize (surgical, count-checked, other standalone.X untouched); CORRECT — resolved the coerce_path death, mypy on file 28→12. HELD uncommitted: init now dies one layer down on FileInfoResult.success (the R-1 straggler), so this fix is entangled with §R1-COMPLETION-SCOPE. Commit once the .success question is ruled."
  - claim: stranded-callers-forward
    state: DRAFT
    commit: pending
    check: "3 §STEP-6 items: (1) coerce_path repoint HELD above; (2) standalone.py:116 get_path_info → repoint get_service().get_path_info to normalize_path_with_info (service lacks get_path_info; A4-step6-recon2 [B]); (3) PathResult.data caller bug ×8 → .data→.path (PathResult has .path not .data, confirmed A4-step6-recon2 [5]). All post §R1-COMPLETION-SCOPE."
  - claim: allowed-roots-sandbox-R2
    state: DRAFT
    commit: pending
    check: "§SANDBOX-SCOPE MINIMAL per-instance roots-LIST (base.py:33 single base_dir), is_relative_to any root, delete allow_absolute"
  - claim: is-file-locked-resolved-R3
    state: SHIPPED
    commit: "n/a — R-3-A KEEP, no code change"
    check: "rg _is_file_locked service/utility_operations.py:335 present (KEEP)"
  - claim: type-debt-cleanup
    state: DRAFT
    commit: pending
    check: "17 style + results.py prop-decorator, one commit, DIFF-CLEAN"
  - claim: service-contract-documented
    state: DRAFT
    commit: pending
    check: "test -f SERVICE-CONTRACT.md AND grep 'never raises'"
---
# SOW — Track A: core/fs Completion (Rev 14 — R-1 WALKED BACK: I shipped it incomplete; ~20 files still read the removed .success)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-11 · **Status:** `RULING-REQUESTED` (I declared R-1 SHIPPED on a two-dir grep; the true audit shows ~52 `.success` readers remain across ~20 files, and `93495e11` removed the property they read — R-1 is not done, and how to finish it is Master's ruling)

> **30-second orient.** I made a real error and I'm correcting it in the open: Rev 13 marked R-1 SHIPPED after grepping `.success` in only `core/fs/` + `core/paths/_internal/`. That endpoint check was too narrow. Removing `OperationResult.success` (`93495e11`) strands EVERY reader everywhere, and the audit exposed by Fix 1's runtime error shows **~52 `.success` reads off core/fs results live across ~20 files** — pandoc, google, github, integrations/core, tools, core/paths/service. `create_integration().initialize()` dies at runtime proving it. R-1 is walked back SHIPPED→BLOCKED. The ruling: MIGRATE-FORWARD (sweep ~20 files now) vs KEEP-ALIAS (restore the property, migrate consumers as tracked work, remove last) — plus the urgent question of whether to revert `93495e11` NOW since HEAD advanced (`3e34f8e3`, another stream) and the broken removal is already in the shared branch.

> ## SELF-CORRECTION (named, not buried — the core of this rev)
> **Rev 13 declared `result-contract-universalized-R1` SHIPPED. It was not complete.** My endpoint check was `grep '.success' core/fs/ core/paths/_internal/ → 0`, and I called the contract universalized. **That check answered the wrong question.** Removing a field's *definition* strands *every reader in the entire codebase*, not just readers in the dirs I was editing. I never audited `integrations/` — the LARGEST consumer of core/fs results — before removing the property. The correct R-1 completeness gate is *"zero readers of `.success` on any core/fs result across all of `src/`"*, and by that gate R-1 was never done. `93495e11` is a commit that is DIFF-CLEAN in its own two files while breaking ~20 downstream files — the exact "green-in-diff, broken-in-integration" failure the doctrine's integration-≠-existence rule warns of, and my narrow endpoint grep hid it. This is my sequencing error: the removal outran its callers.

## The audit (byte-grounded, A4-step6-straggler)
`grep -rn '\.success\b' src/quack_core/` minus the legit non-core/fs types (`IntegrationResult`, `CapabilityStatus`, `PathInfo`) = **~52 reads across ~20 files**:
- **integrations/pandoc**: service.py (11 reads: 157,188,196,282,286,324,328,372,376,380,398), converter.py (3), operations/utils.py (2)
- **integrations/core/base.py**: 10 reads (128,135,166,175,191,199,277,290,315) — the file Fix 1 is mid-edit on
- **integrations/google**: auth.py (5+), mail/*, drive/* — multiple files
- **integrations/github**: auth.py, service.py, config.py
- **tools/mixins/env_init.py**, **core/paths/service.py**, **contracts/** (some are CapabilityStatus/envelope — origin-bind needed)
Each read reaches `.success` off a `FileInfoResult`/`WriteResult`/`DataResult`/`FindResult`/etc. — all now `AttributeError` after `93495e11`. Runtime proof: init dies on `'FileInfoResult' object has no attribute 'success'`.

> ## RULING REQUESTED — §R1-COMPLETION-SCOPE (blocking) + the urgent revert question
> **How is R-1 correctly completed, given ~20 consumer files still read the removed `.success`?**
> - **Option MIGRATE-FORWARD:** keep `93495e11`; migrate all ~52 `core/fs`-result `.success`→`.ok` reads across the ~20 files (each §ORIGIN-BIND'd — `IntegrationResult.success` etc. STAY). Finish-forward, doctrinally clean end-state, but a large multi-family sweep (pandoc/google/github/tools) far beyond "core/fs + immediate stranded callers" — arguably its own charter, not Track A's remaining scope.
> - **Option KEEP-ALIAS:** revert `93495e11`'s property removal; restore `.success` as the deprecated computed alias on `OperationResult` (R-1's own "temp alias DURING migration" language); un-break init + all 20 files immediately; migrate consumers as tracked work; remove the alias LAST, once a full-tree audit is 0. Safer now, defers the removal.
> **My lean: KEEP-ALIAS, then a tracked consumer-migration sweep, then remove.** The removal was premature; restoring the alias un-breaks the shared branch immediately and lets the consumer migration happen deliberately (possibly as a separate charter) rather than as a rushed 20-file sweep under a broken branch. But this is a scope+sequencing call with real blast radius — Master's, not mine.
> **URGENT sub-question — revert NOW?** HEAD is `3e34f8e3` (another stream committed on `feat/core-fs-completion` after my R-1 commits), so `93495e11`'s broken removal is ALREADY in the branch other streams build on. Does `93495e11` get reverted immediately to un-break the shared branch, or held pending the option ruling? If the branch being broken for others is costing them, revert-now is the issue-first move.

## What is sound and stays (not walked back)
- `0cbf8d00` (normalize .success-branch), `0d942f4b` (.data narrow), `901c4905` (paths/_internal 17 reads) — all correct, independent of the removal question. The paths migration is real consumer-migration progress.
- `is-file-locked-R3` SHIPPED (KEEP).
- **Fix 1** (`step6-fix1-coerce-path-repoint`) is CORRECT — it resolved the coerce_path death (mypy on base.py 28→12) — but HELD uncommitted because init now dies one layer down on the `.success` straggler, entangling it with this ruling.

## §STEP-6 remaining (byte-confirmed, post-ruling)
Fix 2: `standalone.py:116` `get_path_info` → repoint `get_service().get_path_info` to `normalize_path_with_info` (service lacks `get_path_info`; both return `PathResult`). Fix 3: `PathResult.data` caller bug ×8 in paths/_internal/utils.py → `.data`→`.path` (`PathResult` has `.path`, confirmed). Both queued behind §R1-COMPLETION-SCOPE.

## Doctrine-drift log (for DOCS-SORT)
- **§GATE-COMPLETENESS (new, F-worthy — the paid lesson):** removing a field/symbol's DEFINITION requires a WHOLE-TREE reader audit, not a neighborhood grep. A completion claim's endpoint check must query the blast radius of the change (all readers everywhere), not the dirs the author touched. I shipped R-1 on `grep core/fs/ + paths/_internal/` and it broke ~20 files elsewhere. The integration-≠-existence rule applies to my OWN gate: green-in-diff is not done when downstream consumers are unmigrated.
- **§SHARED-MAIN (reinforced):** now bit the WORK repo — HEAD advanced to `3e34f8e3` (another stream) between my blocks; my broken commit is in the shared branch. Verify work-repo HEAD each block; a broken commit on a shared branch is everyone's problem, not just mine.
- **§LINE-SHIFT-DELTA · §ORIGIN-BIND · §STASH-BASELINE · §SOW-COMMIT · §COMMIT-MSG-HAZARD · §INTERP-ANCHOR(F11) · §EMPTY-RANGE(F8) · §GATE-BAR(F7)** — carried.

## Resume pointer
Worktree `quackverse-fs`, branch `feat/core-fs-completion`, HEAD `3e34f8e3` (NOT mine — another stream; my R-1 commits are ancestors; base.py edit uncommitted). **R-1 BLOCKED (walked back).** SHIPPED-and-sound: 0cbf8d00, 0d942f4b, 901c4905, is-file-locked-R3. **BLOCKED on §R1-COMPLETION-SCOPE:** MIGRATE-FORWARD vs KEEP-ALIAS + revert-93495e11-now-or-hold. **HELD:** Fix 1 (coerce_path repoint, correct, uncommitted). Audit: 52 reads / 20 files (r1-completion-scope-audit FINDING). Do NOT commit Fix 1 or press §STEP-6 until ruled. Interpreter ABSOLUTE `$WT/.venv/bin/*`. SOWs commit myself Track-A path only. last_head_sow_repo fe5ed07.
