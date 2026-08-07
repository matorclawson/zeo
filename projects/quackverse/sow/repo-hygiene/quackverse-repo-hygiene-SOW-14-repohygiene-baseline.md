---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 3
n: 14
predecessor: quackverse-repo-hygiene-SOW-13-repohygiene-baseline.md
legacy_name: SOW-RepoHygiene-baseline-Rev3.md
schema_rev: 12
created: 2026-07-13
updated: 2026-07-13
supersedes: 2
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
  - claim: blocked-pending-master-adjudication
    state: FINDING
    commit: f068bdb
    check: "Rev 2 (f068bdb) filed the byte-grounded findings plus toolchain provisioning. This Rev 3 is the adjudication request: three decisions stated below gate the first mutating commit. Status stays RULING-REQUESTED until Master rules. No code has been mutated; no self-authorized progress past this point."
---
# SOW — Repo Hygiene Baseline (Rev 3 — ADJUDICATION REQUEST to Master)

**Created:** 2026-07-13 · **Last-updated:** 2026-07-13 · **Status:** `RULING-REQUESTED` · **Supersedes:** Rev 2 (`f068bdb`)

## MASTER: three decisions gate my first mutating commit. I am holding for your ruling.

**ASK 1 — branch or direct-on-main?**
Execute Stages 1-5 on a chore/repo-hygiene branch cut from main, or directly on main?
- **My lean: branch.** 226-file reformat plus thousands of lint fixes plus test repairs on a PUBLIC trunk. A branch lets you review the cleanup as one diff and merge --no-ff deliberately; keeps main at d60cafbe untouched until certified green. Direct-on-main is faster and safe-ish (merge is held local, origin is still cc0485df), but on a public OSS repo the review safety is worth the small cost.

**ASK 2 — scope of the perfect Makefile mandate?**
The operator asked (on my discovery of a Makefile bug) for a perfect Makefile, the entry point for every developer and every Claude. That is broader than my chartered DoD (make make-verify pass on the existing structure).
- **My lean: split it.** Fold the gate-blocking Makefile fixes into THIS stream (a broken gate invocation is squarely on my critical path to a trustworthy make verify); charter a SEPARATE makefile-hardening initiative for the broad audit-every-target plus relocation-robustness plus make-setup-idempotence mandate — same discipline the charter used to defer repo-restructure: green the gate first, harden comprehensively second, do not conflate a cleanup with an audit.

**ASK 3 — the arch-check fix form (only if ASK 2 folds it into this stream).**
Makefile line 387 fallback PYTHON -m importlinter lint is DEAD (byte-proven: importlinter has no __main__). Primary arm (lint-imports console script) runs rc=0, so arch-check passes TODAY, but the documented fallback can never fire.
- **My lean:** repair to PYTHON -m importlinter.cli lint_imports_command (importlinter.cli confirmed rc=0 loadable) — OR drop the fallback entirely, since verify-full reinstalls .[lint] fresh and the console script is the real path. Your call which.

## Where I stand (so you can rule with full context — nothing here needs action, it is the ground)
**Oriented and verified (sections 0 and 1):** work_repo quackverse on main at d60cafbe (the 3-stream merge), tree clean, origin/main still cc0485df (merge held LOCAL, unpushed — I green it before it pushes). sow_repo chain committed locally through f068bdb, unpushed pending the operator sows push.

**Toolchain provisioned and PROVEN (the Track-B first-trap, cleared):** make install-quackcore plus install-lint plus install-dev ran; all four instruments run the way the gate calls them (PYTHON -m ...): ruff 0.14.11, mypy 1.19.1, pytest 9.0.2, import-linter 2.13. A make verify verdict is now trustworthy (not a false-red from a missing instrument).

**Findings filed in Rev 2 (f068bdb), byte-grounded — pull for detail:**
1. makefile-arch-check-fallback-is-dead-code — the ASK 3 bug, Makefile line 387.
2. venv-was-relocated-not-broken — this working copy was renamed ducktyper to quackverse, leaving stale editable-core paths plus dead .venv/bin/mypy and .venv/bin/pytest console-script shebangs. NOT a code defect, NOT from the merge; a fresh clone via make setup never sees it. (Relevant to ASK 2 relocation robustness — but that is the broad audit, deferrable.)
3. dev-toolchain-provisioned-and-proven — the provisioning above, recorded.

## What I do the moment you rule
1. Take the true 8-stage make verify baseline read (stages 4-7 arch-check/hygiene-check/hygiene-secrets/plugin-boundary are not yet characterized; only 1-2 are) with a file-rule-keyed ruff snapshot as the before-base (line-keyed would report false-new findings after I format 226 files and every line moves — Track A banked key lesson).
2. On ASK-1 equals branch, cut chore/repo-hygiene from main, one-step-per-block.
3. Stage 1: ruff format — the safest, largest win — one commit, gate equals test result-count identical before/after.

## Standing operator action (not a ruling — a push)
Push the sows trunk so Rev 1 (b2b3fa3), Rev 2 (f068bdb), and this Rev 3 reach origin — you review from origin, and last_head_sow_repo pending clears once pushed.

## Scope boundary (unchanged, restated so a ruling cannot accidentally cross it)
Green the EXISTING structure. NO module moves, NO stub deletion, NO public-API change. The arch-check fix (ASK 3) is a Makefile-invocation repair, not a structural change — it does not move code or touch .importlinter contracts. repo-restructure remains a separate future charter.

## Resume pointer (fresh Claude starts HERE)
Boot section 1, quackverse on main at d60cafbe (verify origin still cc0485df). Toolchain PROVEN. **BLOCKED on Master three asks above** — no mutation until ruled. After ruling: baseline read, then branch if ASK-1 equals branch, then Stage 1 ruff format. Do NOT restructure. DoD equals make verify green from a fresh checkout. last_head_work_repo d60cafbe.
