---
sow: zeo-rt
project: zero-employee
n: 228
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 227
requested_by: "Publication gate rejects two explicitly fake upstream credential values; preserve the detector and all fixture verdicts"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: principal/rt-broker-door-wire-20261012
last_host: matormini
last_head_sow_repo: 579da26cae7ee0562c224bef75bcd0edb954c01f
last_head_work_repo: d40d36577afb6c878b0f12fbbc370097f74e84d1
next_three_acts:
  - "Shorten only the two known fake values and record the separate local fixture hash"
  - "Run make verify-publish on the exact corrected head on ENG-UK"
  - "File final proof and return the frozen source and publication barrier"
---

# Isolated result and fixture adaptation before edit

**Created: 2026-10-12. Last-updated: 2026-10-12. Status: HELD for the corrected publication gate and a current publication route.**

Source d40d3657 passed all focused race tests in brokerdoor, localci and publish on ENG-UK-0006 UID504. The original wrapper23426 then exited2 and released normally after44seconds: verify-publish correctly rejected the two fake credential assignments in the exact upstream JSON fixture. The detector classified them as credential_assignment_candidate; they are the literal fake-token in negative unknown-field cases, not actual credentials. No gate or detector was bypassed.

Before editing, select the smallest adaptation: shorten only those two synthetic values to fake. Both remain unknown fields and their expected invalid verdicts stay unchanged. Keep every case, name, schema and other instance value unchanged. Record both the unchanged upstream SHA2563394ad34aabfeae2e5cab717d8e31845be66eaa54915f60713cf8cb04c7d45ca and a separately measured local adapted-file hash in pins.json. Correct the documentation that previously claimed the source copy was byte identical. The original unmodified upstream fixture remains recoverable at the pinned upstream commit and prior local source; do not rewrite that provenance. The validator schemas and production credential detector remain unchanged.

Run the same complete verify-publish gate for the new source head under ordinary isolated admission, retain all failed attempt logs, and report the actual gate rather than a full-suite PASS. SOW227 records the production expiry barrier and Go-only release direction; both remain applicable. No current signed publisher route or production Broker call exists.
