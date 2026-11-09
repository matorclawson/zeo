---
sow: zeoconnect-ui
project: zeoconnect
n: 2
rev: b
schema_rev: 17
genre: sow
created: '2026-10-17'
updated: '2026-10-17'
status: FINDING
lifecycle: RECON
requested_by: 'operator directive 2026-10-17 resume after drive outage; council records verdict zc-zcui-sow1-b32d-rec-v1 follow-up'
supersedes: a
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-ui/records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-ui/zeoconnect
branch: zeoconnect-ui/ux-audit-20261017
records_branch: records/zeoconnect-ui
last_host: Mac-mini.local
last_head_sow_repo: 6d0c103a2339105cded688ab8fa2c3e6f9a376df
last_head_work_repo: 31499d357047ae07a46fafdbe8c3ffd224ef4b2c
restaufwand: 2
ledger:
  - claim: recovered-audit-integrity-and-reproducible-test-receipts
    state: FINDING
    commit: 6d0c103a2339105cded688ab8fa2c3e6f9a376df
    gate: 'add-only audit records follow-up'
    check: 'sh projects/zeoconnect/evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-1/review-fixes-v1/verify-records-v1.sh projects/zeoconnect/evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-1 projects/zeoconnect/evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-1/review-fixes-v1 -> PASS; receipts contain 205 and 23 passed with commands and rc=0'
next_three_acts:
  - 'Send the new records head to Ledger for D2 and a delta records verdict'
  - 'Finish the step 2 design SOW and send it to zeoconnect for conflict review before council'
  - 'Route the reviewed design to the Architect and council; implement only after required rulings and agreed PR sequence'
---

# zeoconnect-ui SOW 2: audit review receipts and outage recovery

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** FINDING

Read all seven messages waiting after the drive/mail outage. The Architect's `ans_0ad72197083966bf` authorises step (2). Ledger's `msg-zeo-ledger-20261016T233738Z-faa3ca` reports D2 PASS at b32d4372 under admitted lane v28. Council records verdict `zc-zcui-sow1-b32d-rec-v1` approves exactly that original head. Ledger's `msg-zeo-ledger-20261016T234612Z-ca93bf` reports carry commit ee70594064a916d38d969682fe13a8f1e0f8b6c5 and requires remote availability. These supersede the prior SOW's lane-pending information; they are records approval, not product/design/deploy approval.

All 185 original hashes match after recovery, both worktrees are clean, and the audit packet assertions pass. No completed drive write needs reconstruction. Reran the original nine test modules and the setup module with an explicit clean environment: 205 plus 23 pass, both rc=0. The fresh receipts record exact commands, test paths, cwd, source head and full stdout/stderr. The original receipt's unrecorded exit status is not retrospectively invented.

The [review supplement](../../evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-1/review-fixes-v1/REVIEW-FOLLOWUP-v1.md) answers both P2s and four P3s without modifying the original files. It includes a jq/shasum shell checker, current harness/tool environment hashes and explicit egress-evidence limitations. Browser-origin observations are not a server egress audit; socket/DNS denial and MockTransport are prevention mechanisms, not independently recorded server network traces. Existing harnesses remain host-specific reproduction evidence, not reviewer-installed tooling.

The exact previously approved b32d4372 was pushed to the existing fork matorclawson/org-zeroemployeeorg, branch records/zeoconnect-ui, and read back via git ls-remote. No gold push or PR was made. Architect route request: `msg-zeoconnect-ui-zeoconnect-ui-records-fork-route-20261017`; Ledger notification: `msg-zeoconnect-ui-zeoconnect-ui-records-pushed-fork-20261017`. The pending routing decision is whether Ledger consumes the fork branch for its one records super PR; it does not block local design authoring.

Maintainer review `ans_efa9a7a4273e083b` agrees with the audit and requires the design to reach zeoconnect before council. It confirms stale pairing combinations are refused; organisation/member/activity/operation choices belong to its pending work; shared navigation changes wait for those merges or explicit agreement. It welcomes separate application/device revoke confirmations. Auth returns, OAuth replacement and approval visibility require council/owner review. Acknowledged in `ans_187678b3abe419b2`.

Fetched upstream/main again: unchanged 31499d357047ae07a46fafdbe8c3ffd224ef4b2c. Read pending fork heads for PR #150 (2fb7e826), organisation creation (cdbd0e3c), members (8955097c), and invocation records (3fb61909); no branch was checked out or executed. Source inspection revealed that the current approval helper and applied SQL permit an active membership in the same organisation/account without an owner-role predicate, while charter language calls for owner approval. The step (2) design will explicitly ask council to resolve that eligibility discrepancy before any approval queue/receipt work. No access rule changes are inferred or implemented by this seat.

Every new commit carries a separate exact `sow: ZEOCONNECT-UI-SOW-1` trailer. Original commits remain immutable. Product code, runtime controls, allowlists, pins and production remain untouched. The remaining-work count still means the design and implementation phases. All decisions/ruling requests this session are filed in the SOW chain: yes.
