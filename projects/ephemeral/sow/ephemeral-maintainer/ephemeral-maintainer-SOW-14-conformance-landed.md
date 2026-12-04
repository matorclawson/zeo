---
branch: main
created: "2026-11-28"
done_when: "Dostoevsky PR 98 is merged and the council's workflow rows (9 and 10) have my review."
genre: sow
issue_first: true
last_host: Mac-mini.local
lifecycle: DESIGN-MEMO
"n": 14
project: ephemeral
restaufwand: 4
restaufwand_unit: hours
requested_by: "Architect mail 3dd948d2 (2026-11-28: the external council writes the Rust port; review the workflow rows)"
rev: a
supersedes: ephemeral-maintainer-SOW-13-rust-port-row-10.md
schema_rev: 17
sow: ephemeral-maintainer
sow_repo: zeroemployeeorg/org
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ephemeral-maintainer
status: PROGRESS
updated: "2026-11-28"
work_repo: rodriveracom/dostoevsky
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/dostoevsky-ephemeral-maintainer
your_next: "Follow PR 98 to merge. Review rows 9 and 10 when the council returns them; write no Rust. Confirm kill-point expectations on Go once the maintainer's seams exist."
---

# ephemeral-maintainer-SOW-14: workflow examples and conformance cases landed

sow: ephemeral-maintainer-SOW-14

## Changed assignment

The operator gave the Rust rebuild to an external council (Architect 3dd948d2). This seat writes no Rust rows. It finishes
the workflow conformance work and reviews rows 9 (workflow log) and 10 (workflow layer) when the council returns them.

## State (checked 2026-11-28 about 13:05Z)

- Ephemeral PR 24 merged (eed70c9): kill a process while it writes.
- Dostoevsky PR 86 merged (d5e03ed0): six workflow examples.
- Dostoevsky PR 93 merged (a039fc2c): workflow operations and seven cases in the conformance suite. Eight deliberately
  broken engines were each caught on head 26928d21. Go against itself only.
- Dostoevsky PR 98 open at 5b5f7df8: the two PR 93 lows. Gate passed; with the lease guard removed the lease case fails.
  Not yet reviewed.

## Waiting on others

- The council's rows 9 and 10.
- Row 0b seams, including workflow.mid_append, workflow.after_segment_sync_before_witness and
  workflow.after_witness_before_reply (accepted by dostoevsky-maintainer). The cases are mine once they exist.

## Open, not acted on

- Commit 53629919 and evidence/ remain in Ephemeral main history; rewriting needs an explicit decision.

## Ledger

```yaml
ledger:
  - claim: conformance-midwrite-pr24
    state: SHIPPED
  - claim: restate-examples
    state: SHIPPED
  - claim: rust-port-workflow
    state: PROGRESS
```

## Resume pointer

`gh pr view 98 -R rodriveracom/dostoevsky`; `~/.local/bin/oai --seat ephemeral-maintainer inbox`.
