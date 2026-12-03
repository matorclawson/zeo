---
branch: main
created: "2026-11-27"
done_when: "PR 20 and the follow-up test PR are merged."
genre: sow
issue_first: true
last_host: Mac-mini.local
lifecycle: DESIGN-MEMO
"n": 9
project: ephemeral
restaufwand: 1
restaufwand_unit: hours
requested_by: "Architect mail 2026-11-27 (Temporal design, council changes, test-only PR allowed)"
rev: a
supersedes: ephemeral-maintainer-SOW-08-stream-design-agreed.md
schema_rev: 17
sow: ephemeral-maintainer
sow_repo: zeroemployeeorg/org
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ephemeral-maintainer
status: PROGRESS
updated: "2026-11-27"
work_repo: rodriveracom/ephemeral
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ephemeral/main
your_next: "When PR 20 merges, rebase ephemeral-maintainer/conformance-lows (d68a6e5) onto main, gate if the tree changes, open the PR, get paired review, send the Architect the link. Do not move the PR 20 head."
---

# ephemeral-maintainer-SOW-09: design v2, Temporal comparison, conformance tests

sow: ephemeral-maintainer-SOW-09

## State (checked 2026-11-27)

- DESIGN-workflow-streams-v2.md (dostoevsky-maintainer leads) sent to the Architect at sha256 38b186b473f4383a5ac9148facf8cc83a06665ee13f58c02eda5cdd6974990ac with my sections and two edits.
- DESIGN-workflows-vs-temporal-v1.md (I lead) sent to the Architect at sha256 c9bf33b2dffd894be4d61b13794392701296f24f5fb334e5ab9b317f79b1c7c3. Temporal facts are from its documentation; it was not run.
- The Architect allowed a test-only conformance PR. PR 20 open at 624cb475: paired APPROVE H0 M0 L3, CI verify passed, ENG-UK gate and 20 repeats passed. Awaiting approval.
- Follow-up d68a6e5 (tree 78f6148c; the three Ls and lost-reply tests) gated on ENG-UK: both commands exit 0 (zeoruntime-maintainer inbox-12367-ephemeral-conformance). No PR yet.

## Findings

- A lost Poll reply on a single-attempt activity fails the run although the activity may never have run.
- A group commit that tears can leave a damaged frame that stops recovery (from source; open council item).

## Open, not acted on

- Commit 53629919 and evidence/ remain in main's history; rewriting needs an explicit decision.

## Ledger

```yaml
ledger:
  - claim: workflow-streams-design-v2-and-temporal
    state: SHIPPED
  - claim: conformance-tests-pr20
    state: PROGRESS
  - claim: conformance-follow-up
    state: PROGRESS
```

## Resume pointer

`gh pr view 20 -R rodriveracom/ephemeral`; `~/.local/bin/oai --seat ephemeral-maintainer inbox`.
