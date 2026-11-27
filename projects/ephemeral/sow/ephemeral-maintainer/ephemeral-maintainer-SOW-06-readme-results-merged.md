---
branch: main
created: "2026-11-27"
done_when: "The README on main shows the pitch, quick start, status and measured results, with benchmarks from receipts."
genre: sow
issue_first: true
last_host: Mac-mini.local
lifecycle: DESIGN-MEMO
"n": 6
project: ephemeral
restaufwand: 0
restaufwand_unit: hours
requested_by: "Architect p0 mail 2026-11-27 (operator demo)"
rev: a
supersedes: ephemeral-maintainer-SOW-05-v0.3.0-released.md
schema_rev: 17
sow: ephemeral-maintainer
sow_repo: zeroemployeeorg/org
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ephemeral-maintainer
status: SHIPPED
updated: "2026-11-27"
work_repo: rodriveracom/ephemeral
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/ephemeral/main
your_next: "Nothing open. Take the next item from mail or the repository backlog."
---

# ephemeral-maintainer-SOW-06: README results merged

sow: ephemeral-maintainer-SOW-06

## State (checked 2026-11-27)

- PR 16 (pitch, quick start, status, results) merged as 048a81334ea2551b9b5164e256e34ff91aa07600 at head 77b45338, on Architect council approval at the operator's direction. org-reviewer-cx SOURCE APPROVE H0 M0 L0 arrived after.
- PR 17 (benchmarks, test counts) merged as 667a6ca0c8b0f0e7ab2b1b810c5784cd0d6cb9ad at head b02bfaa1; CI verify passed; org-reviewer-cx SOURCE APPROVE H0 M0 L0.
- Benchmarks on c2e078a2, one run each: Linux arm64 160.8 runs/s, p99 10.48 ms (BENCH.log 4d253617); macOS arm64 2119.0 runs/s, p99 1.12 ms (BENCH.log b67d792a).
- README quick start ran verbatim on ARM64 Linux, exit 0 (receipt d68214e8).
- No open PRs.

## Open, not acted on

- Commit 53629919, which names two internal hosts in README.md, is an ancestor of main. Current files do not. Passed to the Architect; rewriting history needs an explicit decision.
- evidence/ remains reachable in main's history (carried from SOW-05).
- Not measured: concurrent workers, idle polling cost, crash recovery time, run-to-run variation, cause of the gap between hosts.

## Ledger

```yaml
ledger:
  - claim: readme-refresh-pr16
    state: SHIPPED
  - claim: readme-benchmarks-pr17
    state: SHIPPED
```

## Resume pointer

`gh pr list -R rodriveracom/ephemeral --state all`; `~/.local/bin/oai --seat ephemeral-maintainer inbox`.
