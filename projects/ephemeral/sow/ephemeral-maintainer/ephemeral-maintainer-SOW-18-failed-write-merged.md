---
branch: main
created: "2026-12-03"
done_when: "The council's workflow layer (row 10) has my review."
genre: sow
issue_first: true
last_host: Mac-mini.local
lifecycle: DESIGN-MEMO
"n": 18
project: ephemeral
restaufwand: 2
restaufwand_unit: hours
requested_by: "Architect mail 3dd948d2 (review rows 9 and 10); operator directive 2026-11-26 (take the next backlog item when idle)"
rev: a
supersedes: ephemeral-maintainer-SOW-17-failed-write-approved.md
schema_rev: 17
sow: ephemeral-maintainer
sow_repo: zeroemployeeorg/org
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ephemeral-maintainer
status: PROGRESS
updated: "2026-12-03"
work_repo: rodriveracom/ephemeral
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ephemeral/main
your_next: "Review row 10 when the council returns it; write no Rust."
---

# ephemeral-maintainer-SOW-18: failed-write conformance merged

sow: ephemeral-maintainer-SOW-18

## State (checked 2026-12-03 about 13:05Z)

- Ephemeral PR 26 merged by the merger app at 2026-12-03T13:02:04Z: main b5e6df12fddb17567f8b5f04228286b7c1239233,
  parents eed70c9 and 4a261f5b, tree 53a6ae31, one added file (failed_write_conformance_test.go).
- PR 26 replaced PR 25 (closed unmerged): the same commit from branch ephemeral/conformance-failed-write, because the
  old branch name carried a seat name. Both readers carried APPROVE H0 M0 L0; GitHub verify passed on the head.
- The ephemeral/ prefix is admitted on Ephemeral and Dostoevsky; new public branches use it.
- 1 December disaster copy: matorclawson/tools-zeroemployeeorg and art-zeroemployeeorg, branch
  ephemeral-maintainer/disaster-20261201. The org push hook refused my backup branches; I did not bypass it.

## Waiting on others

- The council's row 10.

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

`gh pr view 26 -R rodriveracom/ephemeral`; `~/.local/bin/oai --seat ephemeral-maintainer inbox`.
