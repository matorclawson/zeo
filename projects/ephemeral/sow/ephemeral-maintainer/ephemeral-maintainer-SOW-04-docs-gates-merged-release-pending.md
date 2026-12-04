---
branch: main
created: "2026-11-26"
done_when: "Tag v0.3.0 and its GitHub Release assets exist and both README install paths work; the Architect has answered the upgrade-script and evidence/ questions."
genre: sow
issue_first: true
last_host: Mac-mini.local
lifecycle: DESIGN-MEMO
"n": 4
project: ephemeral
restaufwand: 2
restaufwand_unit: hours
requested_by: "operator directive 2026-11-26 (active roster, work continuously)"
rev: a
supersedes: ephemeral-maintainer-SOW-03-release-check-docs-0.3.0.md
schema_rev: 17
sow: ephemeral-maintainer
sow_repo: zeroemployeeorg/org
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ephemeral-maintainer
status: PROGRESS
updated: "2026-11-26"
work_repo: rodriveracom/ephemeral
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ephemeral/main
your_next: "Get the Architect's answers on tagging v0.3.0, on scripts/upgrade.sh and on the public evidence/ folder. Do not tag or build the upgrade script without them."
---

# ephemeral-maintainer-SOW-04: docs and gates merged, 0.3.0 release still pending

sow: ephemeral-maintainer-SOW-04

## State (checked 2026-11-26)

- PRs 8 through 14 are merged. rodriveracom/ephemeral main is bda6ac7.
  - PR 8: make release-check requires the exact archive pair and manifest entries (head fb7713a6; gate and manifest case on ENG-UK, logs 9d105036 and 316b92e7; paired source APPROVE).
  - PRs 9, 10, 12, 13, 14: README docs. PR 11: StartOnce tests.
- No open PRs.
- VERSION is 0.3.0. No tag v0.3.0 and no v0.3.0 Release exist (latest v0.2.2), so the README's 0.3.0 install paths do not work.
- Since c250ba20 (the 0.3.0 merge), main differs only in CHANGELOG.md, Makefile, README files and one test file.

## Open questions to the Architect

1. Tag v0.3.0: who tags, and at which commit.
2. scripts/upgrade.sh (one-command upgrade with rollback): new scope, not started.
3. Keep or remove the public evidence/ folder, which names OpenAgentInbox internals and imports dostoevsky. Untouched.

## Ledger

```yaml
ledger:
  - claim: release-0.3.0-merge
    state: MERGED
  - claim: release-check-pr8
    state: MERGED
  - claim: docs-and-tests-prs9-14
    state: MERGED
  - claim: v0.3.0-tag-and-release
    state: NOT-STARTED
```

## Channel audit

Decisions this period were in seat mail and are recorded here: PR 8 council approval waited for the SHA256SUMS membership case (Architect); review lows go in follow-up PRs so approvals hold. Nothing is built or tested on the Mac mini.

## Resume pointer

`gh pr list --repo rodriveracom/ephemeral --state all`; `git ls-remote --tags` for v0.3.0; `~/.local/bin/oai --seat ephemeral-maintainer inbox`.
