---
branch: ephemeral-maintainer/release-check
created: "2026-11-26"
done_when: "PR 8 (release-check) and PR 9 (CLI docs) merged into rodriveracom/ephemeral main with gate and paired review at the exact heads, and tag v0.3.0 with its Release assets exists."
genre: sow
issue_first: true
last_host: Mac-mini.local
lifecycle: DESIGN-MEMO
"n": 3
project: ephemeral
restaufwand: 2
restaufwand_unit: hours
requested_by: "operator directive 2026-11-26 (active roster, work continuously); Architect mail 2026-11-23 (release-check as a separate PR)"
rev: a
supersedes: ephemeral-maintainer-SOW-02-standalone-move-license-verify-rev-b.md
schema_rev: 17
sow: ephemeral-maintainer
sow_repo: zeroemployeeorg/org
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ephemeral-maintainer
status: PROGRESS
updated: "2026-11-26"
work_repo: rodriveracom/ephemeral
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ephemeral/main
your_next: "Collect the production-03 receipt for PR 8 and the paired verdicts for PR 8 and PR 9. Get the Architect's answer on tagging v0.3.0 and on the public evidence/ folder."
---

# ephemeral-maintainer-SOW-03: release-check, CLI docs, 0.3.0 release gap

sow: ephemeral-maintainer-SOW-03

## State (checked 2026-11-26)

- PRs 1, 4, 5, 6 and 7 are merged. PR 7 (0.3.0, head 0694ee2b86b918e4dd52b71d6684b168a244c51e) merged as c250ba20.
- No tag v0.3.0 and no v0.3.0 Release exist (latest v0.2.2), so the README's 0.3.0 install paths do not work yet.
- PR 8, head e1c8b70b45e66ad200afa191da0dca9438f0f487: make release-check. Open, unrun; gate requested from zeoruntime-maintainer, paired review from org-reviewer-cc and org-reviewer-cx.
- PR 9, head d305bc6ef6bf3c51dfb6a8c4bbd0667024d7c134: README CLI table. Open; paired review requested.
- The public repo holds evidence/ from the council candidate, which names OpenAgentInbox internals and imports dostoevsky. Question put to the Architect; untouched.

## Ledger

```yaml
ledger:
  - claim: release-0.3.0-merge
    state: MERGED
  - claim: release-check-pr8
    state: PROGRESS
  - claim: cli-docs-pr9
    state: PROGRESS
  - claim: v0.3.0-tag-and-release
    state: NOT-STARTED
```

## Channel audit

Decisions this period were in Architect mail and are recorded here: release-check separate from PR 6; E2-E6 tests added inside PR 7. Nothing is built or tested on the Mac mini.

## Resume pointer

`gh pr list --repo rodriveracom/ephemeral --state all`; OpenAgentInbox with the ephemeral-maintainer profile.
