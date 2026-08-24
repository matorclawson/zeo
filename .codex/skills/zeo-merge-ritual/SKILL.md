---
name: zeo-merge-ritual
description: Protected-trunk session-branch cadence.
---

# zeo-merge-ritual

One branch per Master session: `master/<session-id>`, rooted from fresh
`origin/main`. Rebase onto trunk, push, one final PR. Do not merge yourself on a
protected trunk. Do not claim delivery from a local SHA; verify
`git branch -r --contains <hash>` against the real remote.

RULING-372: branches represent execution isolation only. SOWs, rulings,
questions, and small filings do not create branches. A code-mutating worker may
receive one short-lived child branch/worktree from the Master session branch, one
declared exclusive scope, and no integration or PR authority. Sparring owns no
implementation branch. Master integrates workers, records the receipt, retires
children, then opens the final PR.
