---
sow: zeo-release
project: zero-employee
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: ZEO-RELEASE-SOW-1-archaeology-recon.md
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 1f0cb0c
last_head_work_repo: 1f0cb0c
carry_forward:
  - "the leak-scan gate and its three-class table (REDACT/DECIDE/STRUCTURAL) — never run against a built wheel (ZEO-RELEASE-CHARTER-01-pypi-publish.md:85-136)"
  - "the no-corpus-on-a-clean-machine edge case (does the installed command fail honestly or throw?) — never proven either way (ZEO-RELEASE-CHARTER-01-pypi-publish.md:64-83)"
  - "the project-field collision (intake said `project: zeo`, routed to governance-layer/zero-employee instead) — recorded, never corrected, cites RULING-016 §5 and RULING-208 §1 (ZEO-RELEASE-CHARTER-01-pypi-publish.md:49-54)"
ledger:
  - claim: board-visible-stub
    state: FINDING
    commit: self
    check: "zeo --board | grep zeo-release"
    gate: "none — board-visibility check, not a project verify gate"
---

# STUB — zeo-release (`ZEO-RELEASE-CHARTER-01` — publish `zero-employee` to PyPI, command `zeo`)

The chain is one file: a `genre: charter` work-order (`ZEO-RELEASE-CHARTER-01-pypi-publish.md`,
born `0308b33` 2026-08-07, renamed to its current path `c245a51` 2026-08-09) directing a
never-seated stream to publish the `zero-employee` package to PyPI as the `zeo` command, gated on a
leak scan of the built wheel and a proven behavior on a clean, corpus-less machine. No SOW was ever
filed against it — see `ZEO-RELEASE-SOW-1-archaeology-recon.md` §3a.

Status is **HELD**, not BLOCKED or CLOSEOUT: nothing in the chain names an external obstruction
(3e), and the chain plainly did not complete (3a) — it is a live, actionable charter that no stream
ever began work against. `RULING-225` (2026-08-08, one day after filing) independently confirms the
same resting state ("Status: CHARTERED") that this dir still shows nine days later. It is
ownerless, not stalled-on-something.

Full findings, all citations, and the carry-forward basis: `ZEO-RELEASE-SOW-1-archaeology-recon.md`.
