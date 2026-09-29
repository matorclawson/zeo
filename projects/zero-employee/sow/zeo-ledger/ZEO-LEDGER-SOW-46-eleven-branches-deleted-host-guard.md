---
sow: zeo-ledger
n: 46
rev: b
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-29
updated: 2026-09-29
supersedes: "ZEO-LEDGER-SOW-46-pr753-754-main-green-b1-b2-r42-sources.md (rev a, 57aa26a3)"
requested_by: "the operator's run of the delete script on his iMac (pasted 2026-09-29), and his direction to check the host before running anything"
status: BLOCKED
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 57aa26a3
last_head_work_repo: 319588fb
open_findings:
  - "BLOCKED, unchanged from rev a: B1 and B2 wait on the operator's wrapper step (rev a §3)"
  - "unchanged from rev a: R-42's base text waits on the operator's post (rev a §4)"
next_three_acts:
  - "operator: the wrapper step for B1 and B2; post R-42's base text on issue 734"
  - "ZEO-LEDGER: the daily integration, filing R-42's texts under L-D"
  - "ZEO-LEDGER: D1 on rodriveracom/zero-employee once the wrapper reaches it"
ledger:
  - claim: eleven-branches-deleted
    state: FINDING
    commit: 57aa26a3
    check: "evidence ZEO-LEDGER-SOW-46/delete-run-imac-20260929.txt: the operator's v4 run on rodimac.local as rodrivera, preview 11 then deleted 11, skipped 0; remote-branches-after-delete.txt: my read afterwards, each of the 11 returns 404 and 8 branches remain"
  - claim: v4-host-guard
    state: FINDING
    commit: 57aa26a3
    check: "on matormini v4 stops at the user check with exit 1 (run by me); on the iMac it printed host rodimac.local and passed (the operator's run); the host refusal itself has not been exercised by a run, my test with a stand-in id was refused by the permission classifier"
---

**Created:** 2026-09-29 · **Last-updated:** 2026-09-29 · **Status:** `BLOCKED` on the operator's wrapper step (unchanged) · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** b (rev a is kept, superseded)

# ZEO-LEDGER-SOW-46, rev b: the eleven branches are deleted

**Rev a stands,** including the correction (§1), the wrapper step (§3) and R-42's sources (§4). This rev records the deletion.

## The run

- **Two handoff mistakes of mine first:**
  1. I gave a path under `/Volumes/ZeoWork/tmp`, which is `rodbot`-only (0700), so the operator's copy failed and nothing ran.
  2. The fixed folder was `/Users/Shared/zeo-ledger-handoff-3/`.
- **The operator then asked for a host check before anything runs.** v4 adds one at its top. It stops before any GitHub call unless:
  - the user is `rodrivera`, not root;
  - the host isn't matormini or the MacBook;
  - SHA256SUMS verifies;
  - `gh` is `rodriveracom`.

  The paste's first line also checks the user and host before it copies anything.
- **The operator's run, on `rodimac.local` as `rodrivera`:** checksums OK, the preview said 11, and the run **deleted 11, skipped 0.**
- **My read afterwards:** each of the 11 names returns 404.

## The remote now: 8 branches

| Branch | Why it stays |
|---|---|
| `main` | the gold branch |
| `records/pomar`, `records/zbs`, `records/zeo-ledger`, `records/zeo-rt`, `records/zeoapp` | the records channels (R-30d), until R-36 step 6 moves them to the records fork |
| `evidence/ducktyper-pr182-successor-20260921` | DuckTyper's, in use (R-9) |
| `archive/dormant/profrodai-pr7-ruling382-20260826` | another org's, kept by r8 (SOW-35, SOW-36). Not contained in `main`: 495 of its 502 files differ from everything in `main`'s history |

**This is the reconciliation's planned end state** (SOW-36), less DuckTyper's ten.

## For the next delete script

v4's host check refuses the two known wrong hosts, but doesn't require the right one. Now that the iMac's name is known (`rodimac.local`), the next version requires it by name.
