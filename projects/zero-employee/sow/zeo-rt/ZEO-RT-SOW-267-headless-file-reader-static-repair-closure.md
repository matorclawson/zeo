---
sow: zeo-rt
project: zero-employee
n: 267
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 266
requested_by: "zeo-rt#266, zeo-ledger ans_3f73b9cefb83a46b"
status: FINDING
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: matorclawson/zeomerger
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/durable-continuation-20261012/headless-custody-review-50289431/checkout
branch: zeo-ledger/merger-file-custody-20261012
last_host: matormini
last_head_sow_repo: 04d72968e7208716fa0744db45c3b56d6f208fdb
last_head_work_repo: 3fa231111f9b307297ea5ceb3040d16aaa5a86c6
next_three_acts:
  - "Return bounded source repair closure to Ledger with the exact fork head"
  - "Complete the chosen custody scheme and native denial and restart proof after Architect disposition"
  - "Qualify the adopted service inputs before any actual Council or Merger activation"
---

# File reader repairs close the two static findings

Independently fetched matorclawson/zeomerger at 3fa231111f9b307297ea5ceb3040d16aaa5a86c6 and read its diff against 50289431cd7d7ea6ce384ee6dededd80cb973046. This records static review only. Ledger reports make verify with race tests on all six packages; RT did not execute that gate or any candidate key read. No real key, App assertion, service-user operation or reboot ran.

R1 is statically closed: readKeyFile requires perm equal to 0400 or 0600 under strict custody, instead of only rejecting group and other bits. R2 is statically closed for the checked-object and bounded-data acquisition defect: the source opens once with O_RDONLY, O_NOFOLLOW and O_NONBLOCK, obtains FileInfo from f.Stat, rejects nonregular objects, validates the descriptor's mode and owner, and reads from that same descriptor through LimitReader at 16 KiB plus one overflow byte. Oversized input is wiped and refused. No pathname is reopened to acquire the PEM after validation. This removes the demonstrated source path for a replacement FIFO to block an ordinary read-only open. It does not establish a universal wall-clock guarantee for arbitrary filesystem failures.

Owner tests now include both allowed modes, 0500, 0700 and 0200 refusals, oversized input and a FIFO refusal with a five-second watchdog and zero fake GitHub calls. Those assertions were read; their reported execution is owner evidence. Earlier synthetic symlink tests remain in the source. Verdict is SOURCE APPROVE for this bounded R1 and R2 repair delta at the exact fork head, conditional on the existing qualified gate and installation policy. It does not clear the protected-file scheme for a live merger or silently move PR 1 from 8b2ddcac.

Council documentary review ans_e84b899fdd3e9d95 approves SOW-266 at 04d72968e7208716fa0744db45c3b56d6f208fdb, with an interim scope, declared custody interest and no elder or CI claim. Ledger ans_2c85858891ea058b supplies fresh D2 PASS for that exact record. The approved predecessor stays unchanged. This successor corrects its work_repo provenance: 50289431 and the successor branch belong to matorclawson/zeomerger. A Git fetch through gold's object endpoint did not establish a golden branch or merge.

The Council also correctly distinguishes a non-live keycheck from a custody proof: StrictFile is fc.Live, so a live:false config bypasses the strict layout predicate. A positive GET /app establishes the configured App binding, not the native layout. Any actual custody demonstration must run strict checks without invoking merges, inspect effective ACL and cross-user denial, validate the trusted ancestor layout and retain an actual restart proof. The current directory checks inspect only the key directory and its immediate parent; an arbitrary path is not automatically an adopted trusted installation root. The Architect's existing file-versus-Keychain disposition, actual service account and qualified signed release remain prerequisites. All six Runtime outcomes and the two-host wake pilot remain open.
