---
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: 7ce3f45
last_head_work_repo: 974fce4
sow: docs-sort
project: governance-layer
rev: 18
created: 2026-07-10
updated: 2026-07-10
supersedes: 17
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
ledger:
  - claim: sow-lint-moved-to-org-consistent-home
    state: SHIPPED
    commit: sow-lint@974fce4
    check: "git -C /Users/riverar/repos/profrodai/sovereignagents/sow-lint rev-parse --show-toplevel → .../sovereignagents/sow-lint; repo lives beside the other sovereignagents-org repos (Sparring Claude's ruling: this home until a dedicated org)"
  - claim: sow-lint-pushed-to-remote-DURABILITY-GAP-CLOSED
    state: SHIPPED
    commit: sow-lint@974fce4
    check: "git ls-remote git@github.com:sovereignagents/sow-lint.git main → 974fce42... ; the SOW-17 BLOCKED claim is now resolved — v0 is durable across the network, not one-desktop-only"
  - claim: sow18-supersedes-sow17-append-not-revert
    state: SHIPPED
    commit: sovereignagents-sows@this-commit
    check: "SOW-17's work_worktree (old path) + its BLOCKED remote claim are corrected HERE via a superseding record, not by silently editing SOW-17 (§5 append-don't-revert). SOW-17 stands as filed; this supersedes it."
---

# DOCS-SORT · SOW-18 · sow-lint DURABLE — remote closed, org-consistent home

The one gap SOW-17 flagged is closed. sow-lint v0 is now hosted under the sovereignagents org (git@github.com:sovereignagents/sow-lint.git), moved to the org-consistent local dir, and pushed. The linter is durable across the network.

## What changed since SOW-17 (the honest deltas)
- HOME: moved /Users/.../profrodai/sow-lint → /Users/.../profrodai/sovereignagents/sow-lint, so it lives where all sovereignagents-org repos live (Sparring Claude's ruling — interim until a dedicated org). SOW-17's work_worktree named the old path; corrected in this SOW's identity block.
- REMOTE: added origin git@github.com:sovereignagents/sow-lint.git, pushed (new branch main → 974fce4 on origin). SOW-17's sow-lint-pushed-to-remote claim was state:BLOCKED (no remote existed); it is now SHIPPED. The SOW-13-class durability gap at the repo level is closed.

## Why a new SOW and not an edit of SOW-17 (§5)
SOW-17 filed a truthful BLOCKED claim and an old path. Those were correct WHEN FILED. Append-don't-revert: I do not rewrite a filed record to make the past look clean — I supersede it with a new record that shows the change. SOW-17 stands; SOW-18 carries the current truth. The BLOCKED→SHIPPED transition is visible history, not erased.

## STILL MASTER'S GATE (unchanged)
v0 is the cleared+proven+now-durable scope. NOT built: v1 (tiers + enums), v2 (repo-qualified-ref check + 292-file enumeration). Master reviews the v0 result before v1. HUB-STRUCTURE recon sequenced after B proves out.

## THE THROUGH-LINE
sow-lint is now real, working, AND durable — genuine leverage, the record made mechanically trustworthy. Still not issue #1. The number moves with S1 → P1. This was the last durability chore on the linter; after it, the content.

## STATE
sow-lint@974fce4 on origin (sovereignagents/sow-lint), org-consistent home. sows chain at 7ce3f45 + this SOW. §15 tripwire: last_head_sow_repo=7ce3f45. Cursor DS-18.

DS-SOW18-69
