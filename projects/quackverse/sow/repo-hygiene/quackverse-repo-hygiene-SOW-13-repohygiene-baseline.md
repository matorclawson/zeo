---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 2
n: 13
predecessor: quackverse-repo-hygiene-SOW-12-repohygiene-baseline.md
legacy_name: SOW-RepoHygiene-baseline-Rev2.md
schema_rev: 12
created: 2026-07-13
updated: 2026-07-13
supersedes: 1
status: RULING-REQUESTED
resolved_by: "ruling: RULING-111"
lifecycle: ESCALATION
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse
branch: main
last_host: riverar
last_head_sow_repo: pending
last_head_work_repo: d60cafbe
ledger:
  - claim: dev-toolchain-provisioned-and-proven
    state: FINDING
    commit: d60cafbe
    check: "main venv provisioned via sanctioned targets (make install-quackcore + install-lint + install-dev). All four instruments run THE WAY THE GATE CALLS THEM (PYTHON -m ...): ruff 0.14.11, mypy 1.19.1, pytest 9.0.2 (via -m, rc-proven), lint-imports/import-linter 2.13 (console script, rc=0). Instruments now trustworthy; a gate verdict is no longer a false-red."
  - claim: venv-was-relocated-not-broken
    state: FINDING
    commit: d60cafbe
    check: "uv install output showed editable quack-core swapped from ducktyper-ai/DUCKTYPER/quack-core to ducktyper-ai/QUACKVERSE/quack-core; .venv/bin/mypy and .venv/bin/pytest console-script shebangs still read the dead ducktyper/.venv/bin/python path (byte-proven, sed -n 1p). Root cause: working copy renamed ducktyper to quackverse leaving stale console-script shebangs plus editable core pointing at the old path. NOT a code defect and NOT introduced by the 3-stream merge. Fresh clone via make setup does not carry this; property of THIS relocated working copy only."
  - claim: makefile-arch-check-fallback-is-dead-code
    state: FINDING
    commit: d60cafbe
    check: "Makefile line 387 fallback 'PYTHON -m importlinter lint' cannot execute: 'No module named importlinter.__main__, importlinter is a package and cannot be directly executed' (byte-proven). Runnable module is importlinter.cli (entry-point metadata: lint-imports maps to importlinter.cli:lint_imports_command). Primary arm lint-imports console script runs rc=0 here so arch-check passes TODAY, but the documented fallback is dead and would not fire on a checkout whose console script is unavailable. Proposed fix PROPOSED NOT LANDED: fallback becomes 'PYTHON -m importlinter.cli lint_imports_command' (importlinter.cli confirmed rc=0 loadable). Exact form is Master ruling."
---
# SOW — Repo Hygiene Baseline (Rev 2 — ESCALATION: Makefile finding plus two rulings gate the first mutation)

**Created:** 2026-07-13 · **Last-updated:** 2026-07-13 · **Status:** `RULING-REQUESTED` (two forks below gate my first mutating commit; a FINDING is filed for Master to pull)

> **Authored against `schema_rev: 12`.** The SOW-authoring skill still teaches Rev 11 (its own staleness) — routed to DOCS-SORT, not this stream's to fix. I author against canonical Rev 12.

> **Supersedes Rev 1** (`SOW-RepoHygiene-baseline-Rev1.md`, charter, committed `b2b3fa3`). Rev 1 stays in-chain (append-don't-revert); this rev records boot plus provisioning plus the pre-mutation findings and requests the two rulings the charter said Master owns.

## Where I am (oriented, verified — sections 0 and 1 satisfied)
- **work_repo** `quackverse` at `/Users/riverar/repos/profrodai/ducktyper-ai/quackverse`, on `main` at `d60cafbe` (the 3-stream merge) — HEAD/branch/clean-tree all verified against charter expectations.
- **origin/main** is `cc0485df` — the merge is **held LOCAL, not pushed**. Confirmed live. I green `d60cafbe` BEFORE it pushes, so `main` lands on origin as one clean improvement.
- **sow_repo** `sovereignagents-sows` on `main`; my chain is unpushed (`last_head_sow_repo: pending`) until the operator pushes the sows trunk — Master reviews from origin, so durability waits on that push.

## What I did before touching a single line (provisioning, and why it came first)
The charter's banked first trap (from Track B): **a missing instrument reads as a false red, neither pass nor fail** — "dies at format-check" may really be No module named ruff. So before trusting ANY gate verdict I provisioned and PROVED the toolchain:
1. `make install-quackcore` — editable `quack_core` (the gap Master found at `d60cafbe`: the main venv had no editable core). Its baked-in import assertion greened; independently re-proven.
2. `make install-lint` — `.[lint]` (import-linter).
3. `make install-dev` — `.[dev]` (pytest, mypy, ruff, types-pyyaml).
4. **Proof-of-run the way the gate actually invokes them** — PYTHON -m tool, per Makefile lines 202-247. All green: ruff 0.14.11, mypy 1.19.1, pytest 9.0.2, import-linter 2.13.

### The false-red I nearly walked into (banked)
`.venv/bin/mypy --version` and `.venv/bin/pytest --version` both fail with bad interpreter pointing at a dead ducktyper/.venv path. My first hypothesis — "install-dev will rewrite the wrappers" — was **FALSIFIED**: after install-dev the shebangs were byte-identically still dead (uv saw the dists as satisfied and never regenerated their console scripts). The correct read: **the gate never calls the bare console scripts** — it calls PYTHON -m mypy/-m pytest, which ignore the shebang and use the live interpreter. Proven, not assumed. The dead wrappers are cosmetic-for-the-gate, a symptom of the venv relocation, and a fresh clone via make setup never sees them.

## THE FINDING that needs Master (byte-grounded — Makefile line 387)
The operator asked, on discovering Makefile breakage, that it be documented in a SOW and raised to Master — the Makefile is THE entry point to the project for every developer and every future Claude, so it must be perfect.

**`arch-check` (Makefile line 387) has a dead fallback arm.** The line runs the lint-imports console script, and on failure falls back to PYTHON -m importlinter lint. The intent is "try the console script, else fall back to the module." But PYTHON -m importlinter lint **cannot run** — the importlinter package has no __main__. The runnable module is importlinter.cli (entry-point metadata: lint-imports maps to importlinter.cli:lint_imports_command). So:
- **Today, on this venv:** arch-check PASSES, because the primary arm runs rc=0. The bug is latent.
- **The risk:** the documented fallback is dead code that can never fire. On any checkout where the console script is missing/stale (exactly the relocated-venv condition this working copy just exhibited for mypy/pytest), arch-check would hit the fallback and die with a confusing "cannot be directly executed" instead of running the contracts.

**Proposed fix (PROPOSED, NOT LANDED — I will not land a fix against an unproven cause):** the fallback becomes PYTHON -m importlinter.cli lint_imports_command. importlinter.cli is confirmed loadable (rc=0). The exact form — repair the fallback, or drop it entirely since verify-full reinstalls .[lint] fresh and the console script is the real path — is **Master ruling**, not mine.

**Scope of the audit:** I checked every -m package invocation in the Makefile. Only importlinter is broken; isort 7.0.0, ruff, mypy, pytest, coverage all run via -m. So this is one line, not a riddled file — but see Ruling B on whether a full Makefile audit is warranted.

## THE TWO RULINGS that gate my first mutation

### Ruling A — branch vs direct-on-main (the charter said Master rules this at kickoff)
Do I execute Stages 1-5 **directly on main** (faster; the merge is held local so nothing pollutes origin until I push clean), or cut a **chore/repo-hygiene branch** from main (safer for reviewing a large cleanup on a public OSS repo before it merges)?
- **My lean: a branch.** This is a 226-file reformat plus thousands of lint fixes plus test repairs on a public trunk. A branch lets Master review the whole cleanup as a diff and merge deliberately (--no-ff), and keeps main at d60cafbe untouched until the green result is certified. The speed cost is small; the review safety on a public repo is worth it. But the charter frames direct-on-main as viable, so I defer.

### Ruling B — the "perfect Makefile" mandate: this stream, or a new charter?
The operator instruction (perfect Makefile, it is the entry point) is broader than my chartered DoD (make make-verify pass on the existing structure). The arch-check fallback fix overlaps my Stage 5 (make verify green from a fresh checkout) — a broken gate invocation is squarely in "make the gate trustworthy." But a full Makefile hardening pass (auditing every target, the relocation robustness, make setup idempotence on a fresh clone) may be its own initiative.
- **My lean: fold the gate-blocking fixes into this stream** (arch-check fallback is on my critical path to a trustworthy make verify), and **charter a separate makefile-hardening** for the broader audit — same reasoning the charter used to defer repo-restructure: green the gate first, harden comprehensively second. Master rules.

## The hard scope boundary still holds (unchanged from Rev 1)
Green the EXISTING structure; do NOT restructure. No module moves, no stub deletion, no public-API change. The arch-check fix is a Makefile-invocation repair, NOT a structural change — it does not move code or touch .importlinter contracts.

## Naming-convention note (for DOCS-SORT / Master, not blocking)
The skill (Rev 11) mandates STREAM-SOW-NN-slug.md with numeric identity and NO -RevN suffix. The **entire corpus** (Track A Rev1-22, B Rev1-10, C Rev1-6, and my Rev 1) uses the old -Rev-N convention. No filed SOW follows the new schema yet — it is the unshipped v1 filename check. I filed this rev as SOW-RepoHygiene-baseline-Rev2.md to stay corpus-consistent (walkable chain) rather than be the lone new-convention file. Flagging the gap; the migration is DOCS-SORT charter, not mine to unilaterally start mid-cleanup.

## Discipline ledger (gaps my own gates caught this session)
- Hypothesis "install-dev rewrites wrappers" was **falsified by bytes**; corrected to "gate uses -m, wrappers irrelevant." Did not ship the wrong fix.
- Proposed importlinter.cli fix: initially about to file it bare, but the --help probe printed empty (rc=0); treated empty-output as inconclusive, verified loadability before proposing, and marked the fix PROPOSED-NOT-LANDED.
- uv pip install --reinstall-package without a target was a command error, RETRY, no damage.

## Resume pointer (fresh Claude starts HERE)
Boot section 1, work_worktree quackverse on main at d60cafbe (verify origin/main still cc0485df, merge held local). Toolchain is PROVISIONED and PROVEN (all four instruments green via PYTHON -m); a make verify verdict is now trustworthy. **BLOCKED on two rulings** (A branch vs main; B Makefile scope) before the first mutating commit. Next action after rulings: take the true 8-stage make verify baseline read (stages 4-7 arch-check/hygiene-check/hygiene-secrets/plugin-boundary not yet characterized) with a file-rule-keyed ruff snapshot as the before-base, THEN Stage 1 ruff format. Do NOT restructure. make verify green from a fresh checkout is the DoD. FINDING makefile-arch-check-fallback-is-dead-code awaits Master ruling on the fix form plus Ruling B scope. last_head_work_repo d60cafbe.
