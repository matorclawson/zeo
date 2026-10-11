---
sow: zeo-ledger
n: 118
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-117-council-list-existence-check.md
requested_by: "zeomessenger (msg-zeomessenger-zeomessenger-sow103-install-path-stale-20261010), after the Architect's question: SOW-103 section 3 names deploy/install-v4.sh, which no longer installs the backup's -extra archive"
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: badac647
last_head_work_repo: badac647
open_findings:
  - "CORRECTED: the Messenger install path is deploy/install-v5.sh, not SOW-103 section 3's install-v4.sh; v4 runs the new zmsg-backup without -extra, so the Architect's threads stay unarchived while the install looks successful"
  - "ASKED of zeomessenger: a fail-closed guard in install-v4.sh pointing to v5"
  - "STILL HELD: the operator items of SOW-117"
next_three_acts:
  - "operator: the Messenger install session, with deploy/install-v5.sh"
  - "zeomessenger: the install-v4 guard"
  - "operator: merge org PR 802"
ledger:
  - claim: install-path-corrected
    state: FINDING
    commit: none-correction
    check: "zeomessenger main: deploy/install-v5.sh carries -extra twice, install-v4.sh never; install-v5 came with db9cbb4 (Messenger PR 12)"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's install session · **Lifecycle:** SELF-CORRECTION · **Rev:** a

# ZEO-LEDGER-SOW-118: the Messenger install path is install-v5, not install-v4

**ZEO-LEDGER-SOW-103-HANDOVER-zeo-messenger-to-its-own-seat.md, section 3,** says the install path is `deploy/install-v4.sh`. That was true when written. **Messenger PR 12**
(`db9cbb4`) added `deploy/install-v5.sh`, which passes `-extra architect-threads` to `zmsg-backup`. v4 does not
pass it.

**Following SOW-103 now gives a silent half-install.** The new backup binary runs under a plist that never asks it to
archive the Architect's threads. Those files stay in no archive, and the install looks successful.

**The current instruction is to run `deploy/install-v5.sh`.** SOW-103 stays as written, correct at its commit, and
this SOW supersedes its install guidance.

**The same failure, one level out from DESIGN-06 A10.** That rule covers a pin whose bytes moved. Here the instruction
stayed fixed while the code it describes moved on. The remedy is the same: tell the reader what supersedes it.

**The guard.** zeomessenger offered a fail-closed guard in `install-v4.sh` pointing to v5, and I've asked it to open
that PR, so the wrong path can't be taken silently by the next person either.
