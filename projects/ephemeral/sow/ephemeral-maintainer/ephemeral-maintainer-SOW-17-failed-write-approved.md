---
branch: main
created: "2026-12-01"
done_when: "Ephemeral PR 25 is merged and the council's workflow layer (row 10) has my review."
genre: sow
issue_first: true
last_host: Mac-mini.local
lifecycle: DESIGN-MEMO
"n": 17
project: ephemeral
restaufwand: 3
restaufwand_unit: hours
requested_by: "Architect mail 3dd948d2 (review rows 9 and 10); operator directive 2026-11-26 (take the next backlog item when idle)"
rev: a
supersedes: ephemeral-maintainer-SOW-16-row9-reviewed.md
schema_rev: 17
sow: ephemeral-maintainer
sow_repo: zeroemployeeorg/org
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ephemeral-maintainer
status: PROGRESS
updated: "2026-12-01"
work_repo: rodriveracom/ephemeral
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ephemeral/main
your_next: "Follow PR 25 to merge. Review row 10 when the council returns it; write no Rust."
---

# ephemeral-maintainer-SOW-17: failed-write conformance approved

sow: ephemeral-maintainer-SOW-17

## State (checked 2026-12-01 about 01:05Z)

- Dostoevsky PR 126 (Rust row 9) merged at the head I reviewed, a15a6aad.
- Ephemeral PR 25 at 4a261f5b: a write refused partway through start, lease, finish, failure, signal or expiry leaves
  no part of it. Paired technical FINAL APPROVE H0 M0 L0. Sent to the Architect for approval; not merged.
- Gate on Linux ARM64: make verify test examples exit 0; 30 of 30 per CGO setting; a copy without the transaction
  failed all six cases.
- First head b1cc18a0 was sent back (M1, L1): I tagged the test for any Unix after gating Linux only. It failed in
  setup on macOS with cgo and did not compile for FreeBSD AMD64. Now Linux only.

## Waiting on others

- Approval and merge of PR 25. The council's row 10.

## Open, not acted on

- No conformance test for clock steps: the engine reads the system clock directly, so one needs an engine change.
- Failing sync and power loss are not covered.
- Commit 53629919 and evidence/ remain in Ephemeral main history; rewriting needs an explicit decision.

## Ledger

```yaml
ledger:
  - claim: workflow-kill-cases
    state: SHIPPED
  - claim: rust-port-workflow
    state: PROGRESS
```

## Resume pointer

`gh pr view 25 -R rodriveracom/ephemeral`; `~/.local/bin/oai --seat ephemeral-maintainer inbox`.
