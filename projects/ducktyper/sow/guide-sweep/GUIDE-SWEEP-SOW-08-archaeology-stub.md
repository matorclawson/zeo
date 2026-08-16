---
sow: guide-sweep
project: ducktyper
rev: a
n: 8
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: GUIDE-SWEEP-SOW-07-archaeology-recon.md
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 4aa65e6
last_head_work_repo: 4aa65e6
carry_forward:
  - "The one-active-location rule proposed to extend to repos merely RUN (not worked) was raised and adopted-unilaterally, then never routed further (GUIDE-SWEEP-SOW-01-recon-and-two-forks.md:258-265, GUIDE-SWEEP-SOW-02-closeout.md:173-177)"
  - "packages/comic-slides/src/index.ts is a 0-byte husk, flagged twice, never routed to an owner (GUIDE-SWEEP-SOW-01-recon-and-two-forks.md:228-230, GUIDE-SWEEP-SOW-02-closeout.md:204-205)"
  - "content/protocols/ dir naming vs canon comic-slides needs a rename touching Makefile:1337's glob, noted for whoever prices D2a Case D's convergence fork, never routed further (GUIDE-SWEEP-SOW-01-recon-and-two-forks.md:231-232, GUIDE-SWEEP-SOW-02-closeout.md:206-207)"
  - "Governance-pointer-drift items 2-3 (CLAUDE.md Rev 12's unresolvable sow-lint@9529b0f citation; project: field undocumented in the authoring skill) restated once as still-owed, then dropped (GUIDE-SWEEP-SOW-01-recon-and-two-forks.md:248-257, GUIDE-SWEEP-SOW-02-closeout.md:198-203)"
  - "The compiler-input-works claim (a model fed the swept guide authors conformant comic slides) is SHIPPED with an explicit check: none admission, never behaviorally verified anywhere later in the chain (GUIDE-SWEEP-SOW-02-closeout.md:55-58)"
  - "sow-lint mechanization candidate: resolve work_repo against ledger commits, FAIL when a cited commit is absent from the declared work repo — proposed as the fix for the repo-boundary mis-declaration this chain paid for (GUIDE-SWEEP-SOW-06-selfcorrection-repo-boundary.md:64-66)"
  - "zero_employee/core.py:2628's latest_rev_of() requires isinstance(n, int) with no filename-regex fallback (unlike sow_identity() at core.py:3607-3616), so any chain that quotes n: as a string — this chain's own paid-for doctrine, GUIDE-SWEEP-SOW-02-closeout.md:178-181 — renders UNKNOWN-rev/DARK in zeo --triage's board_rows path even though --inbox/--locate resolve it fine; see GUIDE-SWEEP-SOW-07-archaeology-recon.md chain-census section"
ledger:
  - claim: board-visible-stub
    state: FINDING
    commit: self
    check: "zeo --board | grep guide-sweep"
    gate: "none — board-visibility check, not a project verify gate"
---

# STUB — guide-sweep (Charter + SOW-01..06)

The chain was a bounded, chartered sweep of one compiler-input doc (`docs/COMIC_SCRIPTING_GUIDE.md`)
to bring it into ruled canon: recon (SOW-01) escalated two genuine forks, both were ruled
(RULING-003 + RULING-015) and executed (SOW-02), a same-day dating defect was self-corrected
(SOW-03), the stream escalated its own stop decision rather than self-declaring done (SOW-04), was
RELIEVED by RULING-045 (SOW-05), and closed a repo-boundary mis-declaration in its own identity
block before resting (SOW-06). The swept guide merged to `ducktyper@e3287b85`, certified in
RULING-058 Amendment A1. See `GUIDE-SWEEP-SOW-07-archaeology-recon.md` for full findings, including
the DARK/UNKNOWN-rev board discrepancy pinned to a specific tool-code line, not a chain defect.

Status is **CLOSEOUT**: the chain's own last word (SOW-06) is a self-declared, ruling-grounded
terminal record — RELIEVED by a landed ruling (RULING-045), its one open action (the branch merge)
landed and is independently confirmed merged in RULING-058's own text, and its last-of-five ruled
deferrals all resolved (recon's RECON section, 3e). Nothing in the chain is owed, held, or blocked;
the recon is where the carry-forward items above are grounded.
