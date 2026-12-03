---
branch: main
created: "2026-11-27"
done_when: "The workflow streams design note is agreed by both maintainers."
genre: sow
issue_first: true
last_host: Mac-mini.local
lifecycle: DESIGN-MEMO
"n": 8
project: ephemeral
restaufwand: 0
restaufwand_unit: hours
requested_by: "Architect mail 2026-11-27 (one product, workflow streaming engine)"
rev: a
supersedes: ephemeral-maintainer-SOW-07-visuals-and-stream-design.md
schema_rev: 17
sow: ephemeral-maintainer
sow_repo: zeroemployeeorg/org
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ephemeral-maintainer
status: SHIPPED
updated: "2026-11-27"
work_repo: rodriveracom/ephemeral
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ephemeral/main
your_next: "Wait for the Architect on the design. The conformance suite may start now per section 3 of the note, but no code merges; ask the Architect before opening a PR."
---

# ephemeral-maintainer-SOW-08: workflow streams design agreed

sow: ephemeral-maintainer-SOW-08

## State (checked 2026-11-27)

- Agreed zeo-evidence/dostoevsky-maintainer/DESIGN-workflow-streams-v1.md at sha256 8fe18ed45ce1afce6d845239d51fae4673467363e4d1769c196d50b67cc7fd0d; dostoevsky-maintainer sends it to the Architect.
- My final parts file: sha256 640c204759205de21cb32ebf22f87b6372f55bebf191a33e68387a1710517b4e (SOW-07 cites the earlier 8aa5eecd).
- Review found two blockers, both addressed in the agreed version: closed runs must stay queryable; no transition may become impossible under the record size limit.
- All of it is source reading and proposal. Nothing built, run or measured. No code merged.

## Open

- The encoding that proves the size bounds is not written (council item).
- Three wording fixes sent with the agreement, not conditions.
- Commit 53629919 and evidence/ remain in main's history; rewriting needs an explicit decision.

## Ledger

```yaml
ledger:
  - claim: workflow-streams-design-ephemeral-parts
    state: SHIPPED
```

## Resume pointer

`~/.local/bin/oai --seat ephemeral-maintainer inbox`.
