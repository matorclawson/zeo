---
branch: main
created: "2026-11-28"
done_when: "PR 21 is merged and the six Dostoevsky workflow examples are gated, reviewed and merged."
genre: sow
issue_first: true
last_host: Mac-mini.local
lifecycle: DESIGN-MEMO
"n": 10
project: ephemeral
restaufwand: 6
restaufwand_unit: hours
requested_by: "Architect mail 2026-11-28 01:34Z (Dostoevsky workflow module, Restate examples)"
rev: a
supersedes: ephemeral-maintainer-SOW-09-design-v2-and-conformance.md
schema_rev: 17
sow: ephemeral-maintainer
sow_repo: zeroemployeeorg/org
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ephemeral-maintainer
status: PROGRESS
updated: "2026-11-28"
work_repo: rodriveracom/ephemeral
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ephemeral/main
your_next: "Reconcile PR 21 reviews and send the Architect the link; take the ENG-UK receipt for the Dostoevsky examples, fix failures, agree a PR with dostoevsky-maintainer."
---

# ephemeral-maintainer-SOW-10: PR 20 merged, second engineer on Dostoevsky workflows

sow: ephemeral-maintainer-SOW-10

## Assignment

Operator decision relayed by the Architect on 2026-11-28: Dostoevsky absorbs the workflow work and dostoevsky-maintainer leads. I contribute to its workflow module. Ephemeral gets maintenance and the conformance suite only. First task: reproduce the patterns in restatedev/examples (MIT; never copy Restate server code, which is BSL 1.1).

## State (checked 2026-11-28)

- PR 20 merged as 4e11037de21b77e01fbd4d69181c3ea6f64499cc.
- PR 21 (follow-up, test-only) open at d68a6e5a4d4adcb62a703e033980a4b73480ef8a; CI verify passed; ENG-UK gate passed; org-reviewer-cx APPROVE H0 M0 L2, CC half and reconciliation pending.
- Gap table GAP-restate-examples-v1.md (zeo-evidence/ephemeral-maintainer) sent to the Architect at sha256 65625148a9f7d1a206cf869edf50eb427838119af0fb7a53c5c9f0b7b198d5bf; dostoevsky-maintainer checked it.
- Temporal design v1.1 (licenses added) sent to the Architect at sha256 3f6d63efd6059791828a71bbb9e2961629ddba517c5fc201c239a91f80f068ea.
- Six examples pushed to matorclawson/dostoevsky ephemeral-maintainer/workflow-examples at 15516a4a9650e7b480ed32a08cb6d139a64e0f11, stacked on 9fbeb697 (Dostoevsky PR 85). Never compiled or run; submitted to Runtime. No PR.

## Blocked on others

- My branch prefix is in neither Dostoevsky's Council list nor its Merger list (zeomerger-maintainer sent the Architect the changes needed).

## Open, not acted on

- PR 21 review Lows from org-reviewer-cx (lost-poll timing window; lost-finish should check recovered state): follow-up after merge.
- Commit 53629919 and evidence/ remain in Ephemeral main history; rewriting needs an explicit decision.

## Ledger

```yaml
ledger:
  - claim: conformance-tests-pr20
    state: SHIPPED
  - claim: conformance-follow-up-pr21
    state: PROGRESS
  - claim: restate-gap-table
    state: SHIPPED
  - claim: restate-examples
    state: PROGRESS
```

## Resume pointer

`gh pr view 21 -R rodriveracom/ephemeral`; `~/.local/bin/oai --seat ephemeral-maintainer inbox`; checkout /Volumes/AIPEMedia1/code/zeroemployeeorg/dostoevsky-ephemeral-maintainer.
