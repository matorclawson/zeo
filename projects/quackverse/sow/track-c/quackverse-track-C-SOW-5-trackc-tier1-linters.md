---
sow: quackverse-track-C
n: 5
predecessor: quackverse-track-C-SOW-4-trackc-tier1-linters.md
legacy_name: SOW-TrackC-tier1-linters-Rev5.md
project: quackverse
corpus: org
rev: 5
created: 2026-07-09          # chain origin (Rev 1)
updated: 2026-07-11
supersedes: 4
status: SHIPPED             # ratified complete on independent scope; one deliverable HELD w/ scheduled return
lifecycle: DECISION-RECORD  # banks Master's ratification + the reactivation spec — postdates Rev 4's closeout
issue_first: true

# ── §15 identity block ──────────────────────────────────────────────────
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
sow_branch: main
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-linters
branch: feat/tier1-linters
last_host: riverar
last_head_sow_repo: 7e207b1               # Rev 4's commit on sow_repo main
last_head_work_repo: a3f0e10f             # Tier-1 landing — NOW DURABLE: origin/feat/tier1-linters contains it (pushed, ratify block)

ledger:
  - claim: directional-import-contracts
    state: SHIPPED
    commit: a3f0e10f
    gate: "make arch-check"
    check: "RATIFIED by Master (C-RATIFY): baseline arch-check rc=0; live fire-proof — probe importing quack_core.tools → arch-check rc=2 'Capabilities must not import Tools BROKEN, 3 kept 1 broken', names edge; probe removed → rc=0. Durable: origin/feat/tier1-linters contains a3f0e10f."
  - claim: fs-directionality-linters
    state: SHIPPED
    commit: a3f0e10f
    gate: "make arch-check"
    check: "RATIFIED: _internal↛service + _ops↛results KEPT in baseline. NOTE (Master coordination): at merge, when rebased onto post-Track-A feat/7, RE-RUN the 4 contracts — KEPT proves A migrated to the fs-brief directionality; a BREAK is a real finding that A violated the invariant. These contracts ARE A's migration audit."
  - claim: hygiene-grep-bans
    state: SHIPPED
    commit: a3f0e10f
    gate: "make hygiene-secrets ([6/8]) ; make plugin-boundary ([7/8])"
    check: "RATIFIED: both rc=0 on untouched tree (C-RATIFY HINGE 1). .pyc false-positive fixed (-I --exclude-dir=__pycache__), banked by Master as F10 to DOCS-SORT."
  - claim: success-data-linter-nonblocking
    state: HELD
    commit: none
    check: "none — HELD with a SCHEDULED RETURN (Master owns the trigger). See §A reactivation spec — the scope is load-bearing: target the GENERIC-UNWRAP pattern, NOT DataResult.data (a naive grep '.data' false-fires on the typed field A is KEEPING)."
  - claim: passes-clean-on-current-tree
    state: SHIPPED
    commit: a3f0e10f
    gate: "make arch-check ; make hygiene-secrets ; make plugin-boundary"
    check: "RATIFIED: all three rc=0 on a3f0e10f (C-RATIFY). Zero enumerated known-broken spots."
  - claim: dep-2-ast-grep-unnecessary
    state: FINDING
    commit: a3f0e10f
    gate: "rg 'import.*[Rr]esult|from.*results' core/fs/_ops/"
    check: "RATIFIED by Master (C-RATIFY HINGE 2): ZERO real Result imports in _ops, zero TYPE_CHECKING refs. Ruling: ast-grep-cli permanently UNNECESSARY (not held) — uninstalled unless a future rule needs structural matching. Tier-1 = import-linter + grep, one dep."
---

# SOW — Track C: Tier-1 Linters (Rev 5 — RATIFIED + reactivation spec banked)

**What changed from Rev 4.** Rev 4 filed the closeout as `status: SHIPPED`; Master then **ratified it on bytes** (C-RATIFY: three hinges green) and granted the durability push (C-DURABLE-PUSH: `origin` now contains `a3f0e10f`). This rev banks two things Rev 4 could not carry because they postdate it — the ratification/durability facts, and (the load-bearing one) the **precise reactivation spec** for the one HELD deliverable, so a future Claude builds it correctly instead of re-deriving it wrong.

## A. ▶ success-data linter — REACTIVATION SPEC (banked so it can't be got wrong later)
The `success-data` linter is HELD, not cancelled — it has a **scheduled return** that Master owns the trigger for. When it reactivates, its scope is non-obvious and a naive implementation actively breaks:

- **TRIGGER (Master-owned):** when Stream A lands its **R-1 result-contract work** — which *kills* the generic `HasData`/`normalize.py:51-56` unwrap and *keeps* the typed `DataResult.data` field. Master coordinates the build + the flip to hard-fail as A's final step.
- **SCOPE (load-bearing — get this wrong and the linter is harmful):** the linter must target the **generic-unwrap access pattern**, NOT `DataResult.data`. A naive `grep '\.data'` would **false-fire on the legitimate `DataResult.data`** that A is deliberately keeping. Target the generic unwrap A is removing; leave the typed field alone.
- **MODE at reactivation:** report-only first (as originally chartered), then flip to hard as A's final step — Master coordinates the flip, same as the original HELD note.

This is Master's R-1-FORK-A ruling, re-banked in front of the deliverable so the reactivating Claude reads it before writing a line.

## B. Ratification facts (Master, this session)
- **Ratified complete on independent scope:** the 4 hard linters, each fire-proven (add-violation → RED file:line → remove → clean), Dep-2 resolved by recon, three reclassifications recorded-with-reason.
- **Dep-2 ACCEPTED:** ast-grep-cli permanently unnecessary — no install, ever, unless a future rule needs structural matching.
- **Three reclassifications RULED:** producer↛consumer → routed to a `monorepo-import-graph` linter charter (DOCS-SORT/doctrine to place, out of C's single-work_repo scope); Plugin↛Tool/Cap → grep-ban (correct, fire-proven); "nothing imports a Tool" broad form → Tier-2 candidate (not chartered now — building it now would be the cathedral).
- **Durability:** `git push -u origin feat/tier1-linters` → `origin` contains `a3f0e10f`. SOW-13 stranding risk closed for the work_repo.

## C. Carry-forward / open (not C's to action)
- **sows-repo push (operator):** Rev 3 (`6f82b26`), Rev 4 (`7e207b1`), Rev 5 (this) sit unpushed on sows-repo `main`. A single operator sows-repo push makes all streams' records durable at once — Master flagged this as the operator's action, same bucket as Track A/B's records. NOT C's to action.
- **Merge-time audit (C's scheduled action):** C merges LAST (A→B→C, each rebase + `--no-ff`, certified twice — Master drives). When C rebases onto post-A `feat/7`, re-run the 4 contracts and report KEPT-or-BROKEN — that report is Track A's fs-migration audit.
- **success-data reactivation (C's scheduled return):** per §A, on Master's trigger when A lands R-1.

## D. Resume pointer
Track C is at rest with two scheduled returns (merge-time contract audit; success-data reactivation), both Master-triggered. Work_repo `quackverse-linters` @ `a3f0e10f`, durable on origin. To reproduce the green baseline: `make arch-check && make hygiene-secrets && make plugin-boundary` (all rc=0). Nothing is actionable by C until Master triggers a return.
