---
name: Archive branch merge
overview: Fast-forward `main` to `cursor/rebuild-long-form-factory` (one commit ahead, working tree clean), push `main`, keep the remote feature branch, add an archive tag, and delete only the local feature branch.
todos:
  - id: fetch-verify-ff
    content: Fetch origin and confirm main is still a fast-forward ancestor of the feature branch
    status: completed
  - id: ff-merge-push-main
    content: Checkout main, merge --ff-only, push origin main
    status: completed
  - id: archive-tag
    content: Create and push annotated tag archive/cursor/rebuild-long-form-factory
    status: completed
  - id: delete-local-branch
    content: Delete local cursor/rebuild-long-form-factory; verify only main remains locally and remote branch is kept
    status: completed
isProject: false
---

# Merge factory branch, archive tag, local main only

Current state (verified, working tree clean):

- On `cursor/rebuild-long-form-factory` at `9c6e07e`, tracking origin, up to date
- `main` / `origin/main` at `28d161a`
- `main` is an ancestor of the feature tip: **fast-forward is possible** (`0` commits on main not in feature, `1` commit on feature)
- No existing PR for this head
- Remote: `git@github.com:ducktyper-ai/quacktutorial.git`
- No tags in the repo yet

That one commit is a large rewrite (169 files, +5162 / −22648): “Rebuild QuackTutorial as a long-form tutorial factory.”

## What we will not do

- No force-push, no `--no-verify`, no deleting `origin/cursor/rebuild-long-form-factory`
- No deleting `origin/feature/googleDrive` (out of scope)
- No rebase or merge-commit; `--ff-only` so history stays linear and the archive tag SHA equals `main` after merge

## Sequence

1. `git fetch origin` and re-check that `origin/main` is still an ancestor of `origin/cursor/rebuild-long-form-factory`. Abort if main has moved (would no longer be a safe FF).
2. `git checkout main` then `git merge --ff-only cursor/rebuild-long-form-factory`.
3. `git push origin main` (updates default branch; not a force).
4. Annotated archive tag on that tip:

```bash
git tag -a archive/cursor/rebuild-long-form-factory 9c6e07e -m "Archive cursor/rebuild-long-form-factory after merge to main."
git push origin archive/cursor/rebuild-long-form-factory
```

5. Delete **local** branch only: `git branch -d cursor/rebuild-long-form-factory`. Stay on `main`.
6. Confirm: `git branch` shows only `main`; `git branch -r` still lists `origin/cursor/rebuild-long-form-factory`; tag exists locally and on origin.

Remote after this:

- `origin/main` = `9c6e07e`
- `origin/cursor/rebuild-long-form-factory` still at `9c6e07e` (kept)
- `origin/archive/cursor/rebuild-long-form-factory` tag at the same SHA

Local after this: only `main`, tracking `origin/main`.
