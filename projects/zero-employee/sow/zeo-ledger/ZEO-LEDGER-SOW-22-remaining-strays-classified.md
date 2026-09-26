---
sow: zeo-ledger
n: 22
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
requested_by: "ZEO-LEDGER charter rev 3 section 4 (L-E), org#734 comment 5831168366, body sha256 325069dee514ac9e638092f2047e61fa9812cec1b448373f34096f5d4eeea2bf"
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 385b2a5b
last_head_work_repo: fa1a2413
open_findings:
  - "r3 amendment 1 is still not in ZEO-LEDGER's inbox"
next_three_acts:
  - "elders: review this classification and answer Q-E1 and Q-E2"
  - "ZEO-LEDGER: L-G, the records fork DESIGN SOW"
  - "ZEO-LEDGER: the daily integration for 2026-09-26"
ledger:
  - claim: remaining-strays-classified
    state: FINDING
    commit: 385b2a5b
    check: "evidence ZEO-LEDGER-SOW-22/le-classification.tsv gives one row per directory for all 36 directories in le-profile.tsv (13 under /Volumes/ZeoWork/tmp, 23 under /private/tmp/claude-501), each with class, writer, reason and newest file date; the code-move and launchd-probe logs were checked by git blob against main fa1a2413 and none is there"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `FINDING`, stopped for the elders · **Lifecycle:** RECON · **Rev:** a

# ZEO-LEDGER-SOW-22: the remaining strays, by directory (L-E step 1)

**Nothing in either location is a record that ZEO-LEDGER should land.** 36 directories in total: 13 under `/Volumes/ZeoWork/tmp` and 23 under `/private/tmp/claude-501`. Each has one row in `le-classification.tsv`, and the counts are in `le-profile.tsv`. Nothing has been landed, moved or deleted.

| Class | Dirs | What |
|---|---|---|
| out-of-scope | 7 | DuckTyper (R-9); ProfRod and rasa-community (R-32b). Listed only |
| live-scratch | 6 | ZEO-RT, ZBS, and my own. All written today |
| out-of-lane | 1 | zeocore session scratch: that project's own records lane |
| ops-log, ZEO-RT lane | 2 | `code-move/` and `launchd-probe/`: 11 files from 09-23. The checklist is already on main as ZEO-RT STEPS-06, but these logs are not (checked by blob) |
| scratch | 5 | `sovereign-agent/` (18 663 of its 18 785 files are pytest fixtures in `pytest-of-rodbot`; its 8 685 .md are test output, not records), three dormant Claude sessions, and the edit-diff cache |
| empty | 15 | Claude Code runtime workspaces |

The one `.md`-heavy candidate from the profile was `sovereign-agent`, and it turned out to be test fixtures. The other was the sovereign-agent session with 155 .md, and those are an audit copy of a ProfRod educator zip (R-32b).

## Q-E1: the two ZEO-RT ops logs

- **A.** ZEO-RT lands them under its own `imported/ops/zeo-rt/`, next to STEPS-06.
- **B.** ZEO-LEDGER lands them under `imported/local/`.
- **C.** Leave them as scratch.
- **Recommend A:** the writer is ZEO-RT, and that path is its lane.

## Q-E2: close L-E

- **A.** L-E is closed with no landing. The scratch rows are the operator's to delete or keep, whenever he likes.
- **B.** Land something anyway (name which rows).
- **Recommend A.**
