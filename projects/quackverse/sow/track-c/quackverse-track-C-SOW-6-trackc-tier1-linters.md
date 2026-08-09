---
sow: quackverse-track-C
n: 6
predecessor: quackverse-track-C-SOW-5-trackc-tier1-linters.md
legacy_name: SOW-TrackC-tier1-linters-Rev6.md
project: quackverse
corpus: org
rev: 6
created: 2026-07-09          # chain origin (Rev 1)
updated: 2026-07-11
supersedes: 5
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true

# ── §15 identity block ──────────────────────────────────────────────────
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
sow_branch: main
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-linters
branch: feat/tier1-linters
last_host: riverar
last_head_sow_repo: 70ef102               # Rev 5's commit on sow_repo main
last_head_work_repo: 2646c6c6             # MERGED into feat/7 — Track C landed on the trunk

ledger:
  - claim: tier1-linters-merged-and-migration-audit-passed
    state: SHIPPED
    commit: 2646c6c6
    gate: "make arch-check (the 4 contracts, re-run at merge onto post-A feat/7)"
    check: "MERGED at 2646c6c6. At merge, the 4 directional contracts re-ran onto the tree where A had completed its core/fs migration → 4 KEPT, 0 BROKEN. The linters mechanically CERTIFIED A's _internal/_ops/service migration holds the fs-brief directionality. Auditor-built-last payoff realized."
  - claim: success-data-linter-nonblocking
    state: HELD
    commit: none
    check: "none — HELD→CHARTERED-FORWARD to a fresh session (fs-result-linter-coordination, an A2+C mini-relay). NOT resumed by this stream. Scope carried: target the generic-unwrap pattern, NOT DataResult.data (naive grep '.data' false-fires on the typed field A keeps). See §C."
---

# SOW — Track C: Tier-1 Linters (Rev 6 — CLOSEOUT postmortem)

**What changed from Rev 5.** Rev 5 recorded ratification + durability on the feature branch. This rev closes the stream: Track C **merged into `feat/7` at `2646c6c6`**, and on the way in its directionality contracts ran as Track A's migration audit — **4 kept, 0 broken**. The one HELD deliverable is chartered forward to a fresh session, not resumed here. Track C goes offline.

## A. The merge-audit result (the stream's capstone)
Track C was built last on purpose. When it rebased onto `feat/7` after A completed its core/fs migration, the 4 `import-linter` contracts re-ran against A's migrated tree and returned **4 KEPT, 0 BROKEN**. That is not just "C still passes" — it is a *mechanical certification that A migrated to exactly the directionality the fs-brief mandates* (`_internal` doesn't import `service`; `_ops` doesn't import Result types; capabilities↛tools; integrations-leaf). Had A drifted from the invariant, a contract would have BROKEN and surfaced it at merge. The auditor-built-last design paid off: landing the linter became a proof about the work beneath it.

## B. Learnings banked (Master-directed)
1. **DEP-2: ast-grep was UNNECESSARY, not merely deferred — proven by recon, not assumption.** The `_ops` package had zero `Result` imports and zero `TYPE_CHECKING` type-only refs (only two docstrings saying "Not a public Result"). So `_ops`↛Result is a plain import contract, native to import-linter. The one rule that could have justified a second dependency did not exist in the bytes. Lesson: *recon the actual code before installing a tool to handle a case you assume exists* — the case may not exist. Tier-1 shipped as one dependency (import-linter) + grep. No cathedral.
2. **`__pycache__`/`.pyc` false-positive: sandbox-green ≠ real-tree-green.** The secrets grep-ban passed clean in a sandbox that had no compiled artifacts, then false-fired on the real tree where `.pyc` binaries embed `/Users/` build paths. Caught by the MANDATORY real-tree baseline before commit (§6: prove the instrument against the real ground, not the sandbox); fixed with `-I --include='*.py' --exclude-dir=__pycache__` and re-proven WITH a `__pycache__` present. Nothing broken shipped. (Master banked this as F10 to DOCS-SORT: a grep-ban's proof must be re-run against the real tree with realistic artifacts present.)
3. **Three reclassifications — recorded-with-reason, not silently dropped, all Master-ruled correct.**
   - **producer↛consumer** → out of a single-work_repo's scope (cross-package names don't resolve inside quack-core alone); routed to a **monorepo-import-graph linter charter**. A can't-fire contract was NOT written.
   - **Plugin↛Tool/Cap** → **grep-ban** scoped to `plugin.py` files (a per-subsystem module, no package target for import-linter). Fire-proven.
   - **"nothing imports a Tool" (global)** → shipped the **enforceable core** (non-tool layers ↛ tools); the broad form false-fires on tools' own submodule imports and needs an allowlist/independence design → **Tier-2 candidate**, not built now (building it now = the cathedral).

## C. success-data linter — HELD → CHARTERED-FORWARD (not resumed by C)
The `success`/`.data` linter is NOT resumed by this stream. It is chartered to a **fresh session — `fs-result-linter-coordination`, a small A2+C mini-relay** — which Master owns the trigger for. Scope recorded for the fresh Claude so it picks up clean:
- **Trigger:** Stream A landing its R-1 result-contract work (kills the generic `HasData`/`normalize.py:51-56` unwrap; keeps the typed `DataResult.data`).
- **Scope (load-bearing):** target the **generic-unwrap access pattern**, NOT `DataResult.data`. A naive `grep '\.data'` false-fires on the legitimate typed field A is keeping. Target the generic unwrap A removes; leave the typed field alone.
- **Mode:** report-only first, flip to hard as A's final step; Master coordinates the flip.

## D. Process learnings (this stream's own execution)
- **Transport churn** (download name-collisions `foo.mk` vs `foo-2.mk`; paste-mangling converting Makefile recipe tabs→spaces) cost several cycles. Resolutions that worked: version fragment filenames like scripts (§5); write tab-sensitive files via inline heredoc-to-disk rather than download; verify every copy by MD5/byte-count before trusting it; validate Makefile edits with `make help` (parses the whole file, catches missing-separator). Bank for future stream Claudes: for tab-sensitive artifacts, heredoc-to-disk + a tab-normalization pass beats download.
- **Anchoring every block to its worktree** (§15) repeatedly saved blocks when the operator's prompt had drifted to a different repo between turns — the leading `cd …/quackverse-linters &&` made the drift harmless. Every wrong-repo failure this session was a block that would have been unanchored under the old style; none occurred.

## E. Final disposition
- **Work:** COMPLETE. Merged `feat/7` @ `2646c6c6`; migration audit 4/0.
- **Durability:** work_repo on origin (`a3f0e10f` pushed, then merged); SOW chain Rev 1–6 on sows-repo `main` (Rev 3 `6f82b26`, Rev 4 `7e207b1`, Rev 5 `70ef102`, Rev 6 this) — an **operator sows-repo push** makes the chain records durable (not C's to action).
- **Deferred:** success-data → chartered-forward (§C), fresh session.
- **Stream C:** OFFLINE. No scheduled return under this SOW; the deferred linter is a new charter, not a C resumption.
