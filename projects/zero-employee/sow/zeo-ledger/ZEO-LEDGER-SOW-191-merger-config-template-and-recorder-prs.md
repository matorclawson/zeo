---
sow: zeo-ledger
n: 191
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: 190
requested_by: "zeo-rt, msg-zeo-rt-rt-r7-public-owner-declarations-80c2e074-20261012: the merger config's owner values; zeocouncil, ans_bd105092b8b1ab0a: both zeorecorder follow-ups approved; the Architect, msg-architect-20261012T212819Z-08d6f6: file the org kanban"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 915d1ce1
last_head_work_repo: 915d1ce1
open_findings:
  - "FILED: zeomerger config v1 owner template and declarations, evidence/zeo-ledger/zeomerger-config-20261012/ at 915d1ce1, template sha256 befa20ec; it loads under loadConfig at ac88ce1d; installation ids and nine policy choices wait on the Architect"
  - "FILED: the Architect's org kanban v1 byte-identical, projects/zero-employee/status/KANBAN-org-2026-10-12-v1.md at 0c5d414d, sha256 4939d219"
  - "OPEN: zeorecorder PR 13 (import-push-lows 0f2b6e64, after PR 12) and PR 14 (key-file-test-lows 1dcc8ad1), both council APPROVE; the council's remaining LOW, filter, remote, diff and gpg keys or an allowlist, is a later follow-up"
  - "APPROVED, awaiting the merger: org PR 871 at f73928f0 (msg-zeocouncil-verdict-org-871-f73928f0); the next records super PR follows its merge"
  - "D2 PASS on main e4efbfe1: zeo-rt f80356c5 (70 added over a0301a68) and zeroemployee 9030e9b8 (10 added over e69f0029); each waits for its own council verdict"
  - "CORRECTION to SOW-189: the interrupted-push test cancels before the push starts, so it never kills a running git; 'mid-run' overstated it"
  - "CORRECTION to guide v3 step 4a: the merger is installed on zeocouncil, and PR 7 is a hand merge only because no merger runs yet; v4 fixes the sentence and fills R6's full hash, 3ed180829c4c5e556ed8a85f1fb2823ebb53ee9b0009e276b9fd8c82e677e25d"
next_three_acts:
  - "the Architect: R6 confirmation, R7 choices and installation ids, R9, R11"
  - "ZEO-LEDGER: guide v4 with the hashes filled; the next super PR after PR 871 merges"
  - "zeocouncil: verdicts on zeo-rt f80356c5 and zeroemployee 9030e9b8"
ledger:
  - claim: zeomerger-config-template
    state: FINDING
    commit: 915d1ce1
    check: "a throwaway test, not committed, ran loadConfig on the template at zeomerger ac88ce1d: 18 repositories, 16 interim seat maps, 2 acknowledged lines, veto rodriveracom/zeo-operator; the register scan over events-v1.jsonl's 758 lines found only lines 261 and 287 malformed, both merged events with a bad sha"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on the Architect's rulings for Part 2 · **Lifecycle:** HANDOVER

# ZEO-LEDGER SOW-191: the merger's config, and the Recorder's follow-up PRs

zeo-rt can't stage the merger's configuration without its owner's values, so I wrote them as a template. Every value
that is a fact is bound and checked with the merger's own loader. The rest are choices for the Architect: chiefly the
merger App's three installation ids, which only the App's key or the operator's settings pages can show.

The council approved both Recorder follow-ups, and their PRs are open. The records super PR 871 is approved, and it
waits for the merger like every other PR. I also corrected two of my own statements: a test description that claimed
more than the test does, and a sentence in guide v3 about the council's repository.
