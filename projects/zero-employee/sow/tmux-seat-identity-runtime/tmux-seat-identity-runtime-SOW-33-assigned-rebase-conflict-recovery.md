---
sow: tmux-seat-identity-runtime
n: 33
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
done_when: real conflict tests permit assigned rebase resolution and abort while refusing
  foreign detached state, network mutations during rebase and bypass options; full
  gate passes
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Operator complete Master restoration and required merge ritual
---

# Assigned rebase continuation

The Master boot contract requires rebase before integration. A simple rebase command
allowlist is insufficient: conflicts detach HEAD, and the existing branch guard would
prevent even inspection or abort. Decision: integrate grants may start rebase against
one exact commit SHA and use continue/abort. During a conflict, recognize only private
Git rebase metadata naming the assigned branch with orig-head equal to that branch's
actual ref. Preserve repository/worktree registration identity. Mark the observed
operation explicitly; launch preparation still refuses detached or in-progress work.
During rebase permit read-only commands, staging and rebase continue/abort; refuse
push, GitHub mutations and unrelated integration. No skip, exec, interactive rebase,
update-refs, branch switching or bypass flags. Add real conflicting-commit tests,
including forged/wrong branch metadata and successful abort restoration.

Allocation's four external mutation boundaries now pass actual SIGKILL/replay tests.
Implementation continues before the final gate, live canaries and elders packet.
