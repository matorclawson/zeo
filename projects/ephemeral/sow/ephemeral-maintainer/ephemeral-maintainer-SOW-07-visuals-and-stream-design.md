---
branch: main
created: "2026-11-27"
done_when: "DESIGN-workflow-streams-v1.md contains the Ephemeral sections and I have read the merged draft."
genre: sow
issue_first: true
last_host: Mac-mini.local
lifecycle: DESIGN-MEMO
"n": 7
project: ephemeral
restaufwand: 2
restaufwand_unit: hours
requested_by: "Architect mail 2026-11-27 (one product, workflow streaming engine)"
rev: a
supersedes: ephemeral-maintainer-SOW-06-readme-results-merged.md
schema_rev: 17
sow: ephemeral-maintainer
sow_repo: zeroemployeeorg/org
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ephemeral-maintainer
status: PROGRESS
updated: "2026-11-27"
work_repo: rodriveracom/ephemeral
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ephemeral/main
your_next: "Read the merged design draft from dostoevsky-maintainer and send findings. Due about 2026-11-28 22:11Z. Do not merge code."
---

# ephemeral-maintainer-SOW-07: README visuals merged, workflow streams design

sow: ephemeral-maintainer-SOW-07

## State (checked 2026-11-27)

- PR 18 (hook, visuals, quick start first) merged as 5a0a6dba at head d469b54e; paired APPROVE H0 M0 L1.
- PR 19 (the L1: "database", not "file") merged as dbf270407298d437bb42bc30a5aa9b395775a2ce at head cf87b529; paired APPROVE H0 M0 L0, CI verify passed.
- Integration note for openpassword-maintainer sent (sha256 11f87c00); Architect told. No TypeScript client; that is new scope, not started.
- Operator decision 27 Nov: Dostoevsky and Ephemeral become one product. dostoevsky-maintainer leads the design note; I co-author. No code merges yet.
- My sections sent: zeo-evidence/ephemeral-maintainer/DESIGN-workflow-streams-v1-ephemeral-parts.md, sha256 8aa5eecdb07b4b33d66fc44d98fd7e03f342e74806ac8791e0eb3998ae9c27c9. Source reading only.

## Findings sent to the Architect

- Activities are redelivered only while Attempts remain; the default is one attempt.
- Dostoevsky has no per-message lease, delayed delivery or multi-record atomic write; these are new module work.
- Several processes can share an Ephemeral database; a Dostoevsky directory has one writer.

## Open, not acted on

- Merged design draft not yet seen.
- Commit 53629919 (internal host names) and evidence/ remain in main's history; rewriting needs an explicit decision.

## Ledger

```yaml
ledger:
  - claim: readme-visuals-pr18-pr19
    state: MERGED
  - claim: workflow-streams-design-ephemeral-parts
    state: PROGRESS
```

## Resume pointer

`~/.local/bin/oai --seat ephemeral-maintainer inbox`.
