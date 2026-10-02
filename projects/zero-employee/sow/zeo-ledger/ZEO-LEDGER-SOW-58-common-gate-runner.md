---
sow: zeo-ledger
n: 58
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-02
updated: 2026-10-02
requested_by: "the elders' note of 2026-10-01 (rodriveracom/org-zeroemployeeorg issue 734 comment 5942397930), item 6: a common gate runner that preserves the command's actual exit status and records the tested commit automatically; 'remember next time' is too weak"
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 9d33fac4
last_head_work_repo: 22baeb5a
open_findings:
  - "the shared atomic lock is wired as GATE_LOCK and stays unset until ZEO-RT posts its cross-seat proof"
next_three_acts:
  - "ZEO-LEDGER: every gate from now runs through run-gate-v1.sh"
  - "ZEO-RT: the lock proof; then GATE_LOCK is set to DuckTyper's CLI"
  - "operator: merge PR 760"
ledger:
  - claim: common-gate-runner
    state: SHIPPED
    commit: 9d33fac4
    check: "evidence ZEO-LEDGER-SOW-58/selftest.txt: a passing fixture exits 0; a failing one exits 3 and its report says exit 3 with 2 FAIL lines; a reused output directory, a malformed commit and an unknown profile are refused"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `CLOSEOUT` · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-58: one gate runner, for both repositories

**`run-gate-v1.sh <profile> <40-hex commit> <out-dir>`** (in this SOW's evidence folder). It replaces the hand-written gate lines behind two failures in SOW-54 §2: a trailing `echo` that masked an exit 2, and a commit hash typed from memory.

| It does | So that |
|---|---|
| clones the exact commit into a new directory, and refuses unless `HEAD` equals it and the tree is clean | the tested commit comes from git, never from me |
| runs the gate with its exit status captured directly, with no pipeline and no trailing command | a red gate can't read as green |
| writes `report.txt`: head, profile, command, exit, start, duration, host, load at start and end, ok and FAIL counts, the log's sha256, and the last lines | every PR description and SOW cites one record |
| exits with the gate's own status | callers can't drop it |
| refuses a reused output directory, a malformed commit or an unknown profile | no run overwrites another |
| refuses rather than waits when another `make` or `gmake` runs, or the five-minute load is 8 or over | the interim rule (SOW-56, item 4) is enforced in one place |
| runs the gate inside `$GATE_LOCK` when set | the shared atomic lock drops in without changing the runner |

- **Profiles:** `zero-employee` (`gmake verify` in a clone of the D1 work clone), `org` (`run-org-verify-v2.sh`'s pinned environment), and `selftest-pass` / `selftest-fail`.
- **The self-test passes** (see the evidence).
- **From now on, every gate I report runs through it.**
