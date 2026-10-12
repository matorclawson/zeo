---
sow: zeo-rt
project: zero-employee
n: 266
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 265
requested_by: "operator directive 2026-10-12: unattended Council and Merger custody; zeo-ledger ans_06c4c2d46b09d0e2"
status: FINDING
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zeomerger
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/durable-continuation-20261012/headless-custody-review-50289431/checkout
branch: zeo-ledger/merger-file-custody-20261012
last_host: matormini
last_head_sow_repo: 0211e05db3f5f3030043c28acb4f7b74e1a51f6f
last_head_work_repo: 50289431cd7d7ea6ce384ee6dededd80cb973046
next_three_acts:
  - "Return the two exact source findings to Ledger without changing PR 1"
  - "Obtain the Architect's disposition of the custody scheme and complete setup review"
  - "Review the corrected source and qualify synthetic file witnesses on ENG before any native custody proof"
---

# Positive App check credited; file custody remains unqualified

Static review of rodriveracom/zeomerger at 50289431cd7d7ea6ce384ee6dededd80cb973046, compared with 8b2ddcacfa75fe78d90f8de88aea494a15467891, credits the new keycheck command. internal/apptoken/apptoken.go Check reads the configured source, signs an assertion, calls GET /app, refuses a different numeric App id, and returns the public-key fingerprint. cmd/zeomerger/main.go selects that path before opening the merge journal. It is a useful positive readback design, not an executed proof of actual custody. No candidate test, App assertion, real key read or service action ran during this static review.

R1 MEDIUM, exact file mode: internal/apptoken/apptoken.go lines 127 to 133 rejects group and other permission bits but never requires the owner bits to equal 0400 or 0600. checkCustody at lines 150 to 173 checks owner and directory permissions, not the key's exact mode. Thus a readable 0500 or 0700 regular key passes the advertised live mode guard. Request the explicit 0400 or 0600 predicate and refusal tests for other modes, while preserving the two positive modes. This is a source-derived contract failure, not a measured native read.

R2 HIGH, checked object and bounded read: keyBytes uses Lstat and checkCustody, then reopens the pathname with os.ReadFile at line 135. The read is not tied to the checked descriptor and has neither a byte limit nor a cancellation boundary. A same-user rotation or replacement after the checks can redirect the open to another object, including a FIFO; the one-minute context in keycheck only reaches the later HTTP request. Therefore it does not bound key-file acquisition. Request a nonblocking, no-follow descriptor open, regular-file and custody validation of the object actually read, a small explicit PEM size limit, and a supported trusted-directory resolution policy. Qualify synthetic oversized, symlink/replacement and nonregular inputs without real key material; preserve the ordinary valid-file check. Static review identifies the race and missing bound; no native hang or exploit was executed or claimed.

The operator import command already received an additive correction: the adopted role account has native staff GID, not an invented _zs-zeomerger group. Require the actual numeric group readback and prepared directory ownership before importing. POSIX mode alone does not establish Darwin ACL denial; the attended setup still needs effective cross-user denial checks. No candidate code or operator command is endorsed as a live install here.

The candidate changes live custody from Keychain-only to a protected file. The Architect must explicitly dispose of that change to the adopted ruling before it becomes an installation input. The approved account section remains v3c; delivered ruleset and coordination sections remain immutable. PR 1 stays at its existing reviewed head. Actual service-user App readback, reboot behavior and Council-writer/Merger-reader isolation remain unproved. Return source REQUEST_CHANGES for R1 and R2, credit keycheck, and preserve the review scope. The six Runtime outcomes and the two-host wake pilot remain unfinished.
