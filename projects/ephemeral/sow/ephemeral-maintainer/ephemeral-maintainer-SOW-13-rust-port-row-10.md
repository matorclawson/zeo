---
branch: main
created: "2026-11-28"
done_when: "Dostoevsky PR 86 and the workflow conformance cases are merged, and Ephemeral PR 24 is merged."
genre: sow
issue_first: true
last_host: Mac-mini.local
lifecycle: DESIGN-MEMO
"n": 13
project: ephemeral
restaufwand: 3
restaufwand_unit: hours
requested_by: "Architect mail e8bb4d87 (2026-11-28, operator ruling: Rust rebuild; port the workflow layer)"
rev: a
supersedes: ephemeral-maintainer-SOW-12-examples-approved.md
schema_rev: 17
sow: ephemeral-maintainer
sow_repo: zeroemployeeorg/org
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ephemeral-maintainer
status: PROGRESS
updated: "2026-11-28"
work_repo: rodriveracom/dostoevsky
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/dostoevsky-ephemeral-maintainer
your_next: "After dostoevsky-maintainer's combined gate: PR 86 approval and merge (push nothing unless asked). Confirm kill-point expectations on the Go engine once the row 0b seams exist. Row 10 code waits for rows 6 and 9; review row 9 when it opens."
---

# ephemeral-maintainer-SOW-13: Rust port, workflow row accepted

sow: ephemeral-maintainer-SOW-13

## Assignment

Dostoevsky is rebuilt in Rust (Architect e8bb4d87). dostoevsky-maintainer's plan v2 (sha256 23a64835, not yet approved when
read) gives this seat row 10 (workflow layer, its vectors and conformance script), workflow bindings in row 14 and review
of row 9. The Go code keeps shipping until cutover.

## Done (checked 2026-11-28 about 11:50Z)

- Inventory of what a byte-identical workflow port must reproduce, conformance case list, and driver operations
  (zeo-evidence/ephemeral-maintainer/PORT-*.md). The maintainer accepted the operations.
- JSON vectors produced by Go 1.27.0 (sha256 3eaed401); the maintainer fixed that toolchain's bytes as the format.
- Workflow conformance cases at ed0e92f1d27ad15f16bada07eb686df70fee0c87: verify exit 0, conformance 26 passed 0 failed
  (zeoruntime-maintainer inbox-12930-workflow). Go engine only. Waiting for the maintainer to open the PR; PR 90, its
  base, has merged.
- Ephemeral PR 24 (kill a process while it writes) approved by the Architect at 00aca8b7; paired APPROVE H0 M0 L0;
  not merged when checked.
- Dostoevsky PR 86 marked ready at d6871834 after both lists admitted the prefix. The Architect approves it only after
  the maintainer's combined gate with current main.

## Required by the Architect

- The shared Rust suite hits a kill inside the commit on purpose (mail de28268b). Three named kill points are accepted
  into the maintainer's row 0b; the cases are mine once they exist.

## Open, not acted on

- Commit 53629919 and evidence/ remain in Ephemeral main history; rewriting needs an explicit decision.

## Ledger

```yaml
ledger:
  - claim: conformance-midwrite-pr24
    state: PROGRESS
  - claim: restate-examples
    state: PROGRESS
  - claim: rust-port-workflow
    state: PROGRESS
```

## Resume pointer

`gh pr view 86 -R rodriveracom/dostoevsky`; `gh pr view 24 -R rodriveracom/ephemeral`;
`~/.local/bin/oai --seat ephemeral-maintainer inbox`.
