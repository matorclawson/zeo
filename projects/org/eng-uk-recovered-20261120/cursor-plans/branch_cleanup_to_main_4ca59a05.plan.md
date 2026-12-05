---
name: Branch cleanup to main
overview: No merge/rebase needed for feature work—it is already on main. Tag the two rescue stash commits so they stay reachable, remove the linked worktrees, then delete every local and remote feature branch so only main remains.
todos:
  - id: tag-rescues
    content: Tag rescue/stash-0 and rescue/stash-1 as archive/rescue-stash-* and push tags
    status: completed
  - id: remove-worktrees
    content: Remove ds-6-ghost-gate and gov-rename-zeo worktrees
    status: completed
  - id: delete-local
    content: Delete all local feature/rescue branches; remain on main
    status: completed
  - id: delete-remote
    content: Delete merged remote feature branches + rescue remotes; fetch --prune; verify only main remains
    status: completed
isProject: false
---

# Clean branches down to main only

## Current facts
- `main` == `origin/main` at `608c435` (includes migrate rewrite, migrate_render fix, pydantic lint).
- **Already fully contained in main** (safe to delete after cleanup):
  - local: `cursor/fix-verify-full-and-migrate-render`, `cursor/migrate-typed-claim-rewrite`, `cursor/pydantic-lint-hint-mint`, `ds-6/ghost-gate`, `gov/rename-zeo`
  - remote: those plus `origin/ds-6/board-resolved-by-honour`, `origin/ds-6/commit-check-fixtures`, `origin/ds-6/ruling-210-genre-visibility`, `origin/ds-6/ruling-218-airgap-mint`, `origin/cursor/fix-verify-full-and-migrate-render`
- **Not in main** (unique commits): `rescue/stash-0` (`f8b966d`), `rescue/stash-1` (`e018cab`) — intentional stash archives from the matormini migration.
- **Worktrees blocking branch delete:**
  - `/Users/riverar/repos/profrodai/sovereignagents/worktrees/ds-6-ghost-gate` → `ds-6/ghost-gate`
  - `/Users/riverar/repos/profrodai/sovereignagents/worktrees/gov-rename-zeo` → `gov/rename-zeo`

No rebase/merge of cursor/* or ds-6/* into main is required; history is already preserved on main via merge commits.

## Approach (locked)
1. Stay on `main`, working tree clean.
2. **Preserve rescue commits as tags** (keeps SHAs reachable without branch clutter):
   - `git tag archive/rescue-stash-0 rescue/stash-0`
   - `git tag archive/rescue-stash-1 rescue/stash-1`
   - `git push origin archive/rescue-stash-0 archive/rescue-stash-1`
3. **Remove worktrees** so those branches can be deleted:
   - `git worktree remove --force` for `ds-6-ghost-gate` and `gov-rename-zeo` (or `git worktree remove` if clean).
4. **Delete local branches** (not `main`):
   - `git branch -d` for merged ones; `-D` only if needed for rescue after tagging.
5. **Delete remote branches** via `git push origin --delete <name>` for every feature/rescue remote listed above.
6. `git fetch --prune` and verify:
   - local: only `main`
   - remote heads: only `origin/main` (plus tags `archive/rescue-stash-*`)

## Explicitly not doing
- Not rewriting / squashing main history.
- Not merging rescue stashes into main (they are alternate snapshots; tagging keeps them without reopening old patches).
- Not touching other repos or the parent `sovereignagents` tree beyond removing those two worktrees.

## Risk note
Removing the worktree directories deletes those checkout folders. Commits remain on main (and rescue SHAs remain via tags).
