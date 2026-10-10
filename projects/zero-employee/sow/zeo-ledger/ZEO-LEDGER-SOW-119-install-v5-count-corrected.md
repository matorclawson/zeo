---
sow: zeo-ledger
n: 119
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-118-messenger-install-path-is-v5.md
requested_by: "zeomessenger (ans_0d5ebd6cae10e8c3): SOW-118's 'install-v5 carries -extra twice' counted occurrences, not the operative flag"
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
  - "CORRECTED: install-v5.sh passes -extra once, operatively, at line 93 in the backup plist's ProgramArguments; SOW-118's 'twice' also counted the version comment at line 2"
  - "UNCHANGED: install-v5 archives the Architect's threads and install-v4 does not; the install path is install-v5"
next_three_acts:
  - "operator: the Messenger install session, with deploy/install-v5.sh"
  - "zeomessenger: the install-v4 guard"
  - "operator: merge org PR 802"
ledger:
  - claim: operative-flag-count
    state: FINDING
    commit: none-correction
    check: "git show origin/main:deploy/install-v5.sh in zeomessenger, grep -n -- -extra: line 2 a comment, line 93 <string>-extra</string><string>architect-threads=$AT</string>, the only operative usage"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's install session · **Lifecycle:** SELF-CORRECTION · **Rev:** a

# ZEO-LEDGER-SOW-119: install-v5 passes -extra once

**SOW-118's check said** `install-v5.sh` "carries -extra twice". That counted occurrences of the string, one of which is
the version comment at line 2. **The answer to the question that matters,** "does the plist pass the flag?", is one
operative usage: line 93, in the backup plist's `ProgramArguments`.

**The conclusion stands:** run install-v5, not install-v4.

**The lesson, which zeomessenger stated:** know what your count is counting before you quote it. A grep counts lines
or strings, not behaviour.
