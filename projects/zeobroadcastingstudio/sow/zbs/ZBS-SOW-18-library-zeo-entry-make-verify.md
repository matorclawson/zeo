---
sow: zbs
n: 18
rev: 1
created: 2026-09-25
updated: 2026-09-25
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
requested_by: "elders, ZBS charter rev 2 §5 items 3 and 4 (#735 comment 5831239686)"
authority: "ZBS charter rev 2, #735 comment 5831239686, fetched body sha256 9b55f99c34089cc7d3398f33b8de12f884c3af44c1cfcb2e789ca1f604e588ed; R-35b (RULING-NNN-every-repo-zeo-ready-R35-amendment-1-2026-09-24.md sha256 efe775554c7d12be06af70ecfaf9b0bddefd2d067b1d334fa8bc9e61635be645); CLAUDE.md §6a"
charter: "ZBS charter rev 2, #735 comment 5831239686, sha256 9b55f99c34089cc7d3398f33b8de12f884c3af44c1cfcb2e789ca1f604e588ed"
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
records_branch: records/zbs
last_host: Mac-mini
last_head_sow_repo: 0196bf85
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
title: "Charter §5 items 3 and 4 in the library: the zeo entry in AGENTS.md (PR #5) and the gate named make verify (PR #6), both awaiting the operator"
work_repo: rodriveracom/ducktyper-visuals   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ducktyper-visuals-zbs
branch: "zbs/zeo-entry-2026-09-25 (PR #5); zbs/make-verify-2026-09-25 (PR #6)"
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-18/
last_head_work_repo: "dc9d98e4465c79fd332be1a1629cc9bf5e67ad30 (PR #5); 29e3965418a60961bdf27d62f7a78629841fd1a6 (PR #6)"
standdown_ground: "PRs #5 and #6 need the operator's approval"
next_three_acts: ["after #6 merges, every library SOW cites make verify at the exact head", "line B resumes only after charter §5 is done or ruled (charter §4)", "the calculus batch, when line B resumes"]
ledger:
  - claim: the zeo entry in the library's AGENTS.md (R-35b)
    state: SHIPPED
    commit: dc9d98e4465c79fd332be1a1629cc9bf5e67ad30
    gate: "make check; make review"
    check: "make check exit 0 (20/20 tests) and make review exit 0 (30 visuals, 472 screenshots, 0 issues) at the exact head (readback-01). Seat-attested, not independent. The entry's wording: none — the operator judges it in PR #5."
  - claim: the library's gate named make verify
    state: SHIPPED
    commit: 29e3965418a60961bdf27d62f7a78629841fd1a6
    gate: "make verify"
    check: "make verify exit 0 at the exact head: 20/20 tests; 30 visuals, 472 screenshots, 0 issues (readback-01). Seat-attested, not independent."
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` · **Lifecycle:** HANDOVER

# ZBS-SOW-18: the zeo entry and make verify, in the library

| Charter §5 item | PR @ head | What changes |
|---|---|---|
| 3, the zeo entry | #5 @ `dc9d98e` | The same **"Run under zeo"** section as the studio's (ZBS-SOW-17), with R-35b's four points |
| 4, `make verify` | #6 @ `29e3965` | `make verify` is now the gate: `make check`, then `make review`, which covers screenshots, collisions, contrast, host CSS, the stalled clock and the site pages. `make check` stays the fast loop. `README.md` and `AGENTS.md` rule 6 name it |

**Gates at the exact heads** (readback-01): all exit 0. 20/20 tests; 30 visuals, 472 screenshots, 0 issues.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
