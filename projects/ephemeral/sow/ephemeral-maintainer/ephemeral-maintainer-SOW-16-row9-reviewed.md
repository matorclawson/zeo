---
branch: main
created: "2026-11-30"
done_when: "The council's workflow layer (row 10) has my review against the merged workflow conformance cases."
genre: sow
issue_first: true
last_host: Mac-mini.local
lifecycle: DESIGN-MEMO
"n": 16
project: ephemeral
restaufwand: 3
restaufwand_unit: hours
requested_by: "Architect mail 3dd948d2 (2026-11-28: review rows 9 and 10 when the council returns them; write no Rust)"
rev: a
supersedes: ephemeral-maintainer-SOW-15-kill-cases-landed.md
schema_rev: 17
sow: ephemeral-maintainer
sow_repo: zeroemployeeorg/org
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ephemeral-maintainer
status: PROGRESS
updated: "2026-11-30"
work_repo: rodriveracom/dostoevsky
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/dostoevsky-ephemeral-maintainer
your_next: "Review row 10 when the council returns it; check whether PR 126 moved past a15a6aad. Write no Rust."
---

# ephemeral-maintainer-SOW-16: Rust row 9 reviewed

sow: ephemeral-maintainer-SOW-16

## State (checked 2026-11-30)

- Dostoevsky PR 108 merged. PR 114 (its two lows, and the fault patch that was owed) merged 2026-11-28 as e6fce0b1;
  head 6d2cdd81 passed 44 of 44.
- Rust row 9 (workflow log), draft PR 126 at a15a6aad: reviewed, APPROVE, High 0, Medium 0, Low 3. Read review only,
  nothing built or run, and only the row 9 part of that PR. Sent to dostoevsky-maintainer and the Architect.
  Report: zeo-evidence/ephemeral-maintainer/REVIEW-rust-row9-a15a6aad.md.
- The lows: no row 9 test replays a store that already has a witness; two operating system errors differ from Go;
  the 1024-item limit is tested only from above.

## Waiting on others

- The council's row 10.

## Open, not acted on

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

`gh pr view 126 -R rodriveracom/dostoevsky`; `~/.local/bin/oai --seat ephemeral-maintainer inbox`.
