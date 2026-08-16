---
sow: rebase-coord
project: ducktyper
rev: c
n: 3
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: REBASE-COORD-SOW-2-archaeology-recon.md
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 1f0cb0c
last_head_work_repo: 1f0cb0c
carry_forward:
  - "the 2026-07-12 three-branch rebase order and divergence numbers (font-first, EDITORIAL-DESIGN then LLMaLS-HUD ff, SEAM-2 last) were explicitly RETIRED by RULING-031 §1 and replaced with a corrected five-branch queue (REBASE-COORD-SOW-01...md:18-25,40-74; RULING-031-merge-queue-live-serialization.md:44-48,21-35)"
  - "the closing citation RULING-031 twice instructed rebase-coord to file (\"next rev cites RULING-031 and records the retirement\") was never paid — no second rev exists in this dir (RULING-031-merge-queue-live-serialization.md:47-48,85)"
ledger:
  - claim: board-visible-stub
    state: FINDING
    commit: self
    check: "zeo --board | grep -i rebase-coord → currently 'ducktyper rebase-coord UNKNOWN UNKNOWN -'; after this pair lands, expect a numeric LATEST and status CLOSEOUT"
    gate: "none — board-visibility check, not a project verify gate"
---

# STUB — rebase-coord (`REBASE-COORD-SOW-01` — serialized rebase onto font-inclusive main)

The chain is one file (`REBASE-COORD-SOW-01-serialized-rebase-onto-font-inclusive-main.md`,
2026-07-12, `status: DRAFT`): a coordination charter serializing three feature branches' rebase
onto a font-inclusive `main`, font fix first, two trivial fast-forwards second and third, the one
real replay (SEAM-2) last at a committed pause.

Status is **CLOSEOUT**, not HELD/BLOCKED/STALE, because the chain's own DoD was answered by an
external ruling, not left dangling: `RULING-031` (2026-07-19, `status: ACTIVE`) explicitly names
this SOW as a requester, **ratifies its serialization structure as binding queue law**, and retires
its specific 2026-07-12 numbers in favor of a corrected, larger queue — the coordination question
this chain opened was resolved, just not by a rev filed in this dir. The one thing left genuinely
incomplete is procedural, not substantive: RULING-031 twice instructed "rebase-coord's next rev
cites RULING-031 and records the retirement," and that citation was never filed — this stub and its
recon are the first record of that gap closing.

Full findings, all citations, and the two carried items above: `REBASE-COORD-SOW-2-archaeology-
recon.md`.
