---
sow: zeocouncil
rev: a
n: 2
schema_rev: 17
genre: sow
project: zeocouncil
created: 2026-10-13
updated: 2026-10-13
requested_by: "the Architect, ans_f7223d3bd3268e63: SOW-002 for serve and the follow-ups #12 to #14"
status: PROGRESS
lifecycle: HANDOVER
issue_first: false
done_when: "PRs #12, #13 and #14 merged on rodriveracom/zeocouncil main, each named by its merge commit; for #14, the operator has installed deploy/config-v1.json (sha256 77def83a8415810e886489cfdf97d4e943bc2aaa3e50a1b45950afe091338dcb) and the trusted-v1.json of #11 byte for byte and kickstarted serve, and /v1/health reads back the new reconcile; a submit to a repository without mator-approver is refused as no_installation."
restaufwand: "The Architect's reviews of #12, #13 and #14; the merges; the operator's install and kickstart; then the readback. The installations check (Option 2) only if the Architect asks for it."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeocouncil/wt-org-sow
work_repo: rodriveracom/zeocouncil
work_worktree: /Volumes/ZeoWork/zeocouncil/wt-follow
branch: zeocouncil/records-sow-001-002
work_branch: zeocouncil/followups-v1
last_host: matormini
last_head_sow_repo: e4efbfe16e5d6e8e78e1141ead1f86863f0da4aa
last_head_work_repo: dde3408ac3348a1a4e9fa40470bad259330cff53
open_findings:
  - "OPEN: zeocouncil #12, https://github.com/rodriveracom/zeocouncil/pull/12 , head 6c3ea77e, the review standard records the D5 ruling and its two additions"
  - "OPEN: zeocouncil #13, https://github.com/rodriveracom/zeocouncil/pull/13 , head 68557549, docs describe the journal as hash-chained JSON lines"
  - "OPEN: zeocouncil #14, https://github.com/rodriveracom/zeocouncil/pull/14 , head dde3408a, no_installation, unlisted_repo, seat-name checks, extra App permissions, RasaHQ out of config scope; changes the config sha"
  - "FOUND: mator-approver is not installed on rodriveracom/zeorecorder (the Architect's submit got a 404); the full list needs the App's own key or the operator's settings page (ans_b9d8659d)"
next_three_acts:
  - "zeocouncil: answer the Architect's reviews of #12 to #14 on their delta"
  - "the operator: merge, then install config-v1.json and trusted-v1.json and kickstart serve"
  - "zeocouncil: read back health and the no_installation refusal, then close this SOW with the merge commits"
ledger:
  - claim: The three follow-up PRs are open at verified heads
    state: PROGRESS
    commit: zeocouncil@dde3408ac3348a1a4e9fa40470bad259330cff53
    check: "make verify PASS at each head: #12 6c3ea77e and #13 68557549 at 146 mutations, #14 dde3408a at 156 mutations, all killed."
---

# ZEOCOUNCIL-SOW-002: serve and its follow-ups

## Why

serve, the council's review-lane service, went live in interim mode on 2026-10-12. The rotation to the Architect's delegate
key v2 (PR #11) merged on 2026-10-13. What remains are the follow-ups the reviews asked for, and the refusal the Architect
needed when a submit hit a repository without the approver App.

## Delivery (the Soll)

- The merge commits of #12, #13 and #14 on rodriveracom/zeocouncil main.
- serve running the merged config and trusted keys, read back by sha256 of the installed files and by `/v1/health`.
- A submit for a repository without mator-approver answered `no_installation`, exit 3, instead of a 500.

## Not in this SOW

The `installations` check (Option 2 in ans_b9d8659d) waits for the Architect's answer. If asked for, it is added here as a
new revision with its own delivery.
