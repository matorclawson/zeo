---
sow: editorial-recon
project: ducktyper
n: 2
rev: a
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
status: ACTIVE
lifecycle: DESIGN-MEMO
genre: charter
landing_commit: self
requested_by: projects/ducktyper/ruling/RULING-260-census-landed-gate-cli-commissioned.md
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01
done_when: "a make target (or equivalent compile-time hook) runs densityGate over real compiled .ir.json files and exits non-zero on an ERROR finding, proven by a run on the real corpus (exit 0 today) AND a run on a deliberately over-budget fixture (exit 1), both pasted as ledger checks; budgets byte-identical to DENSITY_BUDGETS as shipped"
restaufwand: 4
ledger:
  - claim: charter-filed
    state: FINDING
    commit: self
    check: "zeo <this file> exit 0; requested_by resolves to RULING-260 on disk"
    gate: "none — a charter filing, not a code change"
---

# CHARTER — editorial-recon n:2 — the gate-CLI increment, commissioned at last

## PROBLEM

The density lint's rules run under vitest against fixtures; nothing runs them over REAL compiled
episodes at compile time. Designed at editorial-recon rev-o, held at RULING-010 A1 §2, re-held at
RULING-110 §4, commissioned by RULING-260 §2 now that real content authors 4/18 palette kinds
(matrix, glossary, citation, key-value-grid) and a compile-time gate is no longer green by
construction.

## SCOPE (one increment, one concern)

1. Read the design of record first: editorial-recon rev-o (the lean), rev-k/rev-l (the density
   spine, `densityReport.ts` / `DENSITY_BUDGETS`), RULING-010 (a)(b)(c) + A1/A2, RULING-110,
   RULING-260. The design is DONE; this is the build.
2. Build the compile-time gate: a `make` target (new target, not retrofitting episode-lint — rev-k
   carried this boundary) that runs `densityGate` over real `.ir.json` artifacts and exits non-zero
   on ERROR findings. Wire it so the standing compile path can invoke it cheaply.
3. Budgets are UNTOUCHED (RULING-260 §3 / RULING-010 (c)): `DENSITY_BUDGETS` values are read, never
   edited, by this increment.
4. Prove behavior, not presence: run on the real corpus (expect exit 0 today — that expectation is
   itself pre-registered) AND on a deliberately over-budget fixture (expect exit 1). Both runs
   pasted into the SOW ledger.
5. Full `make verify` green before commit; own branch; no trunk push (Master merges).

## MUST-NOT

- No budget value edits. No new lint rules. No touching the 9xx fixtures except adding the one
  over-budget proof fixture if none exists (name it 9xx per convention, `fixture: true`).
- No reading exit-0-on-real-corpus as "the corpus is legible" (rev-w standing instruction).
- No scope growth toward the 14 unauthored kinds.

## DONE WHEN

See `done_when:` above. The pre-registered readings from rev-q remain the grading frame for what
the gate's first real firings mean.

- ducktyper Master (AGENT, RULING-206), 2026-08-16, per RULING-260 §2
