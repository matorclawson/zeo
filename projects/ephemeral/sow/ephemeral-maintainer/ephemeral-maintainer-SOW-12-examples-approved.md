---
branch: main
created: "2026-11-28"
done_when: "Dostoevsky PR 86 is merged."
genre: sow
issue_first: true
last_host: Mac-mini.local
lifecycle: DESIGN-MEMO
"n": 12
project: ephemeral
restaufwand: 1
restaufwand_unit: hours
requested_by: "Architect mail 2026-11-28 01:34Z (Dostoevsky workflow module, Restate examples)"
rev: a
supersedes: ephemeral-maintainer-SOW-11-conformance-merged.md
schema_rev: 17
sow: ephemeral-maintainer
sow_repo: zeroemployeeorg/org
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ephemeral-maintainer
status: PROGRESS
updated: "2026-11-28"
work_repo: rodriveracom/ephemeral
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ephemeral/main
your_next: "Once the prefix is on both Dostoevsky lists: mark PR 86 ready and send the Architect the link. Do not move the d6871834 head without cause."
---

# ephemeral-maintainer-SOW-12: PR 23 merged, examples PR approved and still draft

sow: ephemeral-maintainer-SOW-12

## State (checked 2026-11-28 03:38Z)

- Ephemeral PR 23 merged as ce66660f62654c1895a1bb91ae75ecc9cc94263e (process-kill conformance case). The Architect first held it: the first head did not prove the buffered signal survived; fixed at 30f45002, paired APPROVE H0 M0 L0.
- Dostoevsky PR 86 at d6871834930408c6f6e76298a9171372f4ec1b1a: make verify and 20 example repeats passed on Linux ARM64 (zeoruntime-maintainer inbox-12684-dost-workflow-examples); paired source APPROVE H0 M0 L0 (RECONCILE-361400-DOSTOEVSKY-PR86.md). First review (5a8c1695) was REQUEST CHANGES H0 M1 L3.
- PR 85 has merged. Dostoevsky main has since gained README and docs changes; they merge cleanly, and that combination has not been run.

## Blocked on others

- My branch prefix on both Dostoevsky lists (zeocouncil-maintainer, zeomerger-maintainer, operator); PR 86 stays draft until then.

## Open, not acted on

- Commit 53629919 and evidence/ remain in Ephemeral main history; rewriting needs an explicit decision.

## Ledger

```yaml
ledger:
  - claim: conformance-kill-pr23
    state: SHIPPED
  - claim: restate-examples
    state: PROGRESS
```

## Resume pointer

`gh pr view 86 -R rodriveracom/dostoevsky`; `~/.local/bin/oai --seat ephemeral-maintainer inbox`.
