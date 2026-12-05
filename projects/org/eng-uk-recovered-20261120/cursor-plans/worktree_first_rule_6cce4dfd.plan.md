---
name: Worktree First Rule
overview: Persist an always-applied Cursor rule requiring every mutating task to begin in a dedicated, provisioned worktree, keeping the primary checkout and its existing `package-lock.json` change untouched.
todos:
  - id: create-worktree
    content: Create, provision, and enter an isolated worktree
    status: pending
  - id: add-rule
    content: Add the always-applied worktree-first Cursor rule
    status: pending
  - id: verify-rule
    content: Review the diff and run relevant checks
    status: pending
isProject: false
---

# Enforce Worktree-First Changes

1. Before editing, create a dedicated `auto/worktree-first-rule` worktree from `origin/main`, provision it with `dt worktree-provision`, and move this agent into that worktree.
2. Add [`.cursor/rules/worktree-first.mdc`](.cursor/rules/worktree-first.mdc) as an `alwaysApply: true` rule. It will require agents to create and enter their own `<seat>/<topic>` worktree before any file mutation, use the repo provisioning command, never perform implementation in the primary checkout, and run `dt verify` before handoff.
3. Keep the rule aligned with the existing ritual in [`.claude/WORK-REPO.md`](.claude/WORK-REPO.md), then inspect the diff and run the relevant lightweight documentation/repository checks.

The HUD feedback is retained as context only; this change will not implement any HUD fixes.