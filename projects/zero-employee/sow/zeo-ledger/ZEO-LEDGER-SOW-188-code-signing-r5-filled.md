---
sow: zeo-ledger
n: 188
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: 187
requested_by: "the Architect, ans_5409d5ea7edc2dcb: ask zeoapp and zeocore directly for section 8A's four values, and send him r5's sha when it is filled"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 874122b5
last_head_work_repo: 874122b5
open_findings:
  - "FILED: projects/zero-employee/design/RULING-DRAFT-code-signing-r5.md at 874122b5, sha256 d9615a57ce6f531c376a30d41ee0299501f2164da7965e563f85008d96a764be, git blob f3e427e5; r4 marked SUPERSEDED-BY r5; r3 (6b32a36f) untouched"
  - "FILLED from zeoapp's declaration ans_0a49125942b7bead (ZEOAPP-SOW-207 at a1a5a7d6, sha256 82334076) as agreed by zeocore (msg-zeocore-20261012T210409Z-249d16, ans_6a757d82f4a81901; ZEOCORE-SOW-32 rev d at ab6af5dd, sha256 49ff0800, verified): product zeoapp, node eng-uk-0006.tail29b7b0.ts.net, repository rodriveracom/zeoapp, outer org.zeroemployee.zeo.operator with its main executable, nested ac.zeo.zeoapp.console-renderer and ac.zeo.zeoapp.swiftterm-resources only; 3 items and 29,405,740 bytes, within (f)"
  - "RESOLVED: zeoapp named a second nested identifier, for the codeless SwiftTerm resource bundle, which zeocore's first relay read as one; zeocore chose to list and sign it, SOW-32 rev d section 1.7"
  - "OPEN outside this ruling: ZeoApp's release manifest is not yet on rodriveracom/zeoapp main, so (b) admits no ZeoApp request until it is"
  - "SENT: r5's sha and the operator ask to the Architect, msg-zeo-ledger-20261012T210759Z-54cffb"
next_three_acts:
  - "the Architect: put r5, or r3 for Pomar alone, in the operator's signing batch"
  - "operator: sign r5 at sha256 d9615a57"
  - "ZEO-LEDGER: record the signature receipt when he signs"
ledger:
  - claim: code-signing-r5-filled
    state: FINDING
    commit: 874122b5
    check: "diff r3 r5 removes only header lines, revision, supersedes, updated, requested_by and the status line; diff r4 r5 removes only the header, 8A (i) and (j), and the four DECLARE rows plus the outer row; api-push-records-v17 PUSH VERIFIED at 874122b5"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on the operator's signature · **Lifecycle:** DESIGN-MEMO

# ZEO-LEDGER SOW-188: the code-signing ruling r5, filled and ready to sign

zeoapp declared its values and zeocore agreed them, so r5 fills section 8A's entry: ZeoApp is built on the same
node as Pomar, from `rodriveracom/zeoapp`, and signs its renderer and its SwiftTerm resource bundle as nested items
under the App's existing identifier. It is small: three items and about 28 MiB, well within the limits, which don't
change.

Everything r3 says is still there unchanged, so one signature on r5 covers Pomar and ZeoApp. ZeoApp is signed
unattended only once its manifest is merged and zeocore's step supports bundles.
